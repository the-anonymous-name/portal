class BillsController < ApplicationController
  before_action :require_login
  before_action :require_employee!

  def index
    @bills = current_user.bills.order(created_at: :desc)
  end

  def new
    @bill = current_user.bills.new
  end

  def create
    @bill = current_user.bills.new(bill_params)
    @bill.status = :pending

    if @bill.save
      redirect_to bills_path, notice: "Bill submitted successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def bill_params
    params.require(:bill).permit(:amount, :bill_type)
  end
end
