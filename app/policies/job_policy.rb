class JobPolicy < ApplicationPolicy
  def index?
    true
  end

  def show?
    record_owner_or_admin? || assigned_plumber? || reporter? || user.scheduler? || user.accountant?
  end

  def create?
    user.super_admin? || user.admin? || user.reporter?
  end

  def new?
    create?
  end

  def update?
    record_owner_or_admin? || assigned_plumber? || user.accountant? || user.reporter?
  end

  def edit?
    update?
  end

  def destroy?
    user.super_admin? || user.admin? || user.reporter?
  end

  def schedule?
    user.scheduler? || user.super_admin?
  end

  def print?
    user.scheduler? || user.super_admin? || user.reporter?
  end

  def bulk_whatsapp?
    user.scheduler? || user.super_admin?
  end

  def add_extra_day?
    user.scheduler? || user.super_admin? || user.admin?
  end

  def add_extras?
    user.reporter? || user.scheduler? || user.super_admin? || user.admin?
  end

  def close?
    user.admin? || user.super_admin? || user.accountant?
  end

  def update_status?
    record_owner_or_admin? || assigned_plumber? || user.accountant?
  end

  def update_job_type?
    record_owner_or_admin? || assigned_plumber? || user.accountant? || user.scheduler?
  end

  def update_assigned_to?
    record_owner_or_admin? || user.accountant? || user.scheduler?
  end

  private

  def record_owner_or_admin?
    user&.super_admin? || user&.admin? || record.user_id == user.id
  end

  def assigned_plumber?
    record.assigned_to_id == user.id
  end

  def reporter?
    user.reporter?
  end

  class Scope < Scope
    def resolve
      case user.role
      when "super_admin", "admin", "accountant"
        scope.all
      when "scheduler"
        scope.all
      when "reporter"
        scope.all
      when "plumber"
        scope.where(assigned_to: user)
      else
        scope.none
      end
    end
  end
end
