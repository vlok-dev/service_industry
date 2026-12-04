class RetentionsController < ApplicationController
  before_action :require_manager, except: %i[index show client_retentions]
  before_action :set_retention, only: %i[show edit update destroy]
  before_action :set_client, only: %i[client_retentions]

  def index
    @clients = Client.where(retention_client: true).ordered
    @client_retention_counts = Retention.group(:client_id).count
  end

  def client_retentions
    @retentions = @client.retentions.ordered
    @total_due = @retentions.sum(:amount)
  end

  def show
  end

  def new
    @retention = Retention.new
  end

  def create
    @retention = Retention.new(retention_params)
    # If client_id is provided in params, use that client
    if params[:retention][:client_id].present?
      @retention.client = Client.find(params[:retention][:client_id])
      @retention.client_name = @retention.client.name
    else
      @retention.client = @client || resolve_client
      @retention.client_name = @retention.client&.name || retention_params[:client_name]
    end
    if @retention.save
      respond_to do |format|
        format.html { redirect_to retentions_path, notice: "Retention was created." }
        format.json { render json: { success: true, retention: { id: @retention.id, project_name: @retention.project_name, invoice_number: @retention.invoice_number, date_held: @retention.date_held, amount: @retention.amount } } }
      end
    else
      respond_to do |format|
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: { success: false, errors: @retention.errors.full_messages }, status: :unprocessable_entity }
      end
    end
  end

  def edit
  end

  def update
    @retention.client = resolve_client
    if @retention.update(retention_params)
      respond_to do |format|
        format.html { redirect_to retentions_path, notice: "Retention was updated." }
        format.json { render json: { success: true } }
      end
    else
      respond_to do |format|
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: { success: false, errors: @retention.errors.full_messages }, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @retention.destroy
    respond_to do |format|
      format.html { redirect_to retentions_path, notice: "Retention was deleted." }
      format.json { render json: { success: true } }
    end
  end

  private

  def require_manager
    return if current_user.admin? || current_user.super_admin? || current_user.scheduler? || current_user.reporter?

    redirect_back(fallback_location: root_path, alert: "You are not authorized to manage retentions.")
  end

  def set_retention
    @retention = Retention.find(params[:id])
  end

  def set_client
    @client = Client.find(params[:client_id])
  end

  def resolve_client
    client_id = retention_params[:client_id]
    return Client.find(client_id) if client_id.present?

    name = retention_params[:client_name].to_s.strip
    return nil if name.blank?

    Client.find_or_create_by(name: name)
  end

  def retention_params
    params.require(:retention).permit(
      :client_id, :client_name, :project_name, :date_held,
      :amount, :invoice_number, :release_date
    )
  end
end
