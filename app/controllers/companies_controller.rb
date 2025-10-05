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

  def edit_notes
    @company = Company.find(params[:id])
    @field = params[:field]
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

  def toggle_hiring
    @company = Company.find(params[:id])

    if @company.currently_hiring
      @company.update(currently_hiring: false, job_spotted_at: nil)
    else
      @company.update(currently_hiring: true, job_spotted_at: Date.today)
    end

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to root_path }
    end
  end

  def update
    @company = Company.find(params[:id])

    if @company.update(company_params)
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @company, notice: "Company updated successfully!" }
      end
    else
      render :edit_notes, status: :unprocessable_entity
    end
  end

  private

  def company_params
    params.require(:company).permit(
      :name, :website, :careers_url, :favourite, :currently_hiring,
      :job_spotted_at, :glassdoor_rating, :tech_stack, :size, :remote,
      :general_notes, :application_notes
    )
  end
end
