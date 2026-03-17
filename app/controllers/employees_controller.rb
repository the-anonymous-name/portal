class EmployeesController < ApplicationController
  before_action :require_login
  before_action :require_admin!
  before_action :set_employee, only: %i[show edit update destroy]

  def index
    @employees = Employee.includes(:department, :user).order(:first_name, :last_name)
  end

  def show
  end

  def new
    @employee = Employee.new
  end

  def edit
  end

  def create
    ActiveRecord::Base.transaction do
      user = User.new(name: employee_full_name, email: employee_params[:email], role: :employee)
      user.password = employee_params[:password]
      user.save!

      @employee = Employee.new(employee_attributes.merge(user: user))
      @employee.save!
    end

    redirect_to employee_path(@employee), notice: "Employee created successfully."
  rescue ActiveRecord::RecordInvalid
    render :new, status: :unprocessable_entity
  end

  def update
    ActiveRecord::Base.transaction do
      @employee.user.assign_attributes(name: employee_full_name, email: employee_params[:email])
      @employee.user.password = employee_params[:password] if employee_params[:password].present?
      @employee.user.save!
      @employee.update!(employee_attributes)
    end

    redirect_to employee_path(@employee), notice: "Employee updated successfully."
  rescue ActiveRecord::RecordInvalid
    render :edit, status: :unprocessable_entity
  end

  def destroy
    @employee.destroy!
    redirect_to employees_path, notice: "Employee deleted successfully."
  end

  private

  def set_employee
    @employee = Employee.includes(:department, :user).find(params[:id])
  end

  def employee_params
    params.require(:employee).permit(:first_name, :last_name, :email, :designation, :department_id, :password)
  end

  def employee_attributes
    employee_params.except(:password)
  end

  def employee_full_name
    [employee_params[:first_name], employee_params[:last_name]].join(" ")
  end
end
