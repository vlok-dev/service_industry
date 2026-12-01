require "csv"

class VehiclesController < ApplicationController
  before_action :require_fleet_access!
  before_action :set_vehicle, only: %i[show edit update destroy]

  def index
    @vehicles = Vehicle.ordered.includes(:vehicle_tools)
    @q = params[:q].to_s.strip
    if @q.present?
      term = "%#{ActiveRecord::Base.sanitize_sql_like(@q)}%"
      @vehicles = @vehicles.where(
        "LOWER(name) LIKE LOWER(:q) OR LOWER(registration_number) LIKE LOWER(:q) OR LOWER(plumber_name) LIKE LOWER(:q) OR LOWER(assistant_name) LIKE LOWER(:q)",
        q: term
      )
    end
  end

  def import
  end

  def import_create
    if params[:file].blank?
      redirect_back(fallback_location: vehicles_path, alert: "Please select a CSV or Excel file to upload.")
      return
    end

    file = params[:file]
    ext = File.extname(file.original_filename).downcase
    content_type = file.content_type

    unless %w[.csv .xls .xlsx].include?(ext) || content_type == "text/csv" || content_type == "text/tab-separated-values" || content_type&.include?("spreadsheet")
      redirect_back(fallback_location: vehicles_path, alert: "File must be a CSV or Excel file (.csv, .xls, .xlsx).")
      return
    end

    imported = 0
    failed = 0

    # Parse file based on extension
    rows = parse_spreadsheet(file, ext)

    rows.each_with_index do |row, idx|
      line_num = idx + 2
      vehicle_name = (row["Vehicle"] || "").strip
      registration_no = (row["Registration No"] || "").strip
      mileage_on_inspection_raw = (row["Mileage on Inspection"] || "").strip
      service_date_raw = (row["Service Date"] || row["Service date"] || "").strip
      mileage_at_service_raw = (row["Mileage at Service"] || "").strip
      next_service_due_raw = (row["Next service due"] || "").strip
      comments = (row["Comments"] || "").strip

      Rails.logger.info "CSV Import row #{line_num}: vehicle_name=#{vehicle_name.inspect}, registration_no=#{registration_no.inspect}"

      if vehicle_name.blank?
        failed += 1
        Rails.logger.warn "Skipping row #{line_num}: no vehicle name"
        next
      end

      # Extract numeric mileage from strings like "189 656 km on 08/08"
      mileage_on_inspection = extract_mileage(mileage_on_inspection_raw)
      mileage_at_service = extract_mileage(mileage_at_service_raw)
      next_service_due_mileage = extract_mileage(next_service_due_raw)

      # Parse dates with multiple format support
      service_date = parse_flexible_date(service_date_raw)
      next_service_due_date = parse_flexible_date(next_service_due_raw)

      vehicle = Vehicle.find_or_initialize_by(name: vehicle_name)
      vehicle.registration_number = registration_no if registration_no.present?
      vehicle.current_mileage = mileage_on_inspection if mileage_on_inspection > 0
      vehicle.last_service_date = service_date if service_date.present?
      vehicle.service_mileage = mileage_at_service if mileage_at_service > 0
      vehicle.next_service_due_date = next_service_due_date if next_service_due_date.present?
      vehicle.last_service_notes = comments if comments.present?

      if vehicle.save
        imported += 1
      else
        failed += 1
        Rails.logger.warn "Failed to import row #{line_num}: #{vehicle.errors.full_messages.join(', ')}"
      end
    end

    redirect_to vehicles_path, notice: "#{imported} vehicles imported successfully#{" (#{failed} failed)" if failed > 0}."
  end

  def parse_spreadsheet(file, ext)
    tempfile = file.tempfile
    tempfile.rewind

    if ext == ".xlsx" || ext == ".xls" || file.content_type&.include?("spreadsheet")
      # Excel file - use roo
      spreadsheet = Roo::Spreadsheet.open(tempfile.path, extension: ext.delete("."))
      sheet = spreadsheet.sheet(0)
      headers = sheet.row(1).map(&:to_s).map(&:strip)
      rows = []
      (2..sheet.last_row).each do |i|
        row_data = sheet.row(i)
        row_hash = {}
        headers.each_with_index do |header, idx|
          row_hash[header] = row_data[idx]&.to_s || ""
        end
        rows << row_hash
      end
      rows
    else
      # CSV/TSV file
      csv_text = tempfile.read
      csv_text = csv_text.force_encoding("UTF-8")
      unless csv_text.valid_encoding?
        csv_text = csv_text.force_encoding("ISO-8859-1").encode("UTF-8")
      end
      csv_text = csv_text.sub(/\A\xEF\xBB\xBF/, "")

      # Detect delimiter (comma or tab)
      first_line = csv_text.lines.first
      delimiter = first_line.include?("\t") ? "\t" : ","
      Rails.logger.info "CSV Import: first_line=#{first_line.inspect}, delimiter=#{delimiter.inspect}"

      parsed = CSV.parse(csv_text, headers: true, liberal_parsing: true, col_sep: delimiter) || []
      Rails.logger.info "CSV Import: headers=#{parsed.headers.inspect}, row_count=#{parsed.size}"
      parsed.map { |r| r.to_h.transform_keys { |k| k.to_s.strip } }
    end
  end

  def show
  end

  def new
    @vehicle = Vehicle.new
    @vehicle.vehicle_tools.build
  end

  def create
    @vehicle = Vehicle.new(vehicle_params)
    if @vehicle.save
      redirect_to vehicles_path, notice: "Vehicle was created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @vehicle.vehicle_tools.build if @vehicle.vehicle_tools.empty?
  end

  def update
    if @vehicle.update(vehicle_params)
      redirect_to vehicles_path, notice: "Vehicle was updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @vehicle.destroy
    redirect_to vehicles_path, notice: "Vehicle was deleted."
  end

  private

  def require_fleet_access!
    return if current_user.can_manage_fleet_vehicles?

    redirect_to root_path, alert: "You are not authorized to access this page."
  end

  def set_vehicle
    @vehicle = Vehicle.find(params[:id])
  end

def vehicle_params
    params.require(:vehicle).permit(
      :name, :registration_number, :current_mileage, :service_mileage, :last_service_date, :next_service_due_date,
      :last_service_notes,
      vehicle_tools_attributes: %i[id name quantity signed_off signed_by signed_on notes _destroy]
    )
  end

  def extract_mileage(text)
    return 0 if text.blank?
    cleaned = text.gsub(/[^\d\s]/, "").strip
    parts = cleaned.split(/\s+/)
    parts.first&.to_i || 0
  end

  def parse_flexible_date(text)
    return nil if text.blank?
    formats = [
      "%d/%m/%Y", "%d-%m-%Y", "%d/%m/%y", "%d-%m-%y",
      "%m/%Y", "%m-%Y", "%m/%y", "%m-%y",
      "%d/%m", "%d-%m",
      "%d/%b/%Y", "%d-%b-%Y",
      "%Y-%m-%d"
    ]
    formats.each do |fmt|
      begin
        return Date.strptime(text.strip, fmt)
      rescue ArgumentError
        next
      end
    end
    begin
      Date.parse(text.strip)
    rescue ArgumentError
      nil
    end
  end
end
