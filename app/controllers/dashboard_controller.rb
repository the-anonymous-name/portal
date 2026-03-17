class DashboardController < ApplicationController
  before_action :require_login

  def show
    if current_user.admin?
      @employees_count = Employee.count
      @departments_count = Department.count
      @pending_bills_count = Bill.pending.count
      @recent_bills = Bill.includes(user: :employee).order(created_at: :desc).limit(5)
    else
      @employee = current_user.employee
      @recent_bills = current_user.bills.order(created_at: :desc).limit(5)
    end
  end
end
