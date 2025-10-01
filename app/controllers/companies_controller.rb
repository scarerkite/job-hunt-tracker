class CompaniesController < ApplicationController
  def index
    @companies = Company.sorted_for_list
  end

  def new
    @company = Company.new
  end

  def show
    @company = Company.find(params[:id])
  end

  def create
    @company = Company.new(company_params)
    if @company.save
      flash[:success] = "Company successfully created"
      redirect_to root_path
    else
      flash[:error] = "Something went wrong"
      render "new"
    end
  end

  def check
    @company = Company.find(params[:id])
    @company.update(last_checked_at: Time.current)

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to root_path }
    end
  end

  def toggle_favourite
    @company = Company.find(params[:id])
    @company.update(favourite: !@company.favourite)

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to root_path }
    end
  end

  private

  def company_params
    params.require(:company).permit(
      :name, :website, :careers_url, :favourite, :currently_hiring,
      :job_spotted_at, :glassdoor_rating, :tech_stack, :size, :remote,
      :why_interested, :general_notes, :application_notes
    )
  end
end
