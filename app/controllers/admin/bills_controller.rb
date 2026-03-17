class Admin::BillsController < ApplicationController
  before_action :require_login
  before_action :require_admin!
  before_action :set_bill, only: :update

  def index
    @bills = Bill.includes(user: :employee).order(created_at: :desc)
  end

  def update
    if Bill.statuses.keys.exclude?(params[:status])
      redirect_to admin_bills_path, alert: "Unsupported bill action."
      return
    end

    @bill.update!(status: params[:status])
    redirect_to admin_bills_path, notice: "Bill #{params[:status]} successfully."
  end

  private

  def set_bill
    @bill = Bill.find(params[:id])
  end
end
