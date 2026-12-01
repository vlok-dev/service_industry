class Vehicle < ApplicationRecord
  has_many :vehicle_tools, dependent: :destroy
  accepts_nested_attributes_for :vehicle_tools, allow_destroy: true, reject_if: :all_blank

  validates :name, presence: true

  scope :ordered, -> { order(:id) }

  def registration_status
    return "Unknown" if registration_expiry.blank?
    return "Expired" if registration_expiry < Date.current
    return "Due soon" if registration_expiry <= 30.days.from_now.to_date
    "Active"
  end

  def service_status
    return "Unknown" if next_service_due_date.blank?
    
    # Try to parse date from string (e.g. "201 000 km" or "15/01/2025")
    parsed_date = parse_date_from_string(next_service_due_date)
    return "Unknown" if parsed_date.nil?
    
    return "Overdue" if parsed_date < Date.current
    return "Due soon" if parsed_date <= 14.days.from_now.to_date
    "OK"
  end

  private

  def parse_date_from_string(text)
    return nil if text.blank?
    
    formats = [
      "%d/%m/%Y", "%d-%m-%Y", "%d/%m/%y", "%d-%m-%y",
      "%m/%Y", "%m-%Y", "%m/%y", "%m-%y",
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
