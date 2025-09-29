class CompaniesController < ApplicationController
  def index
    @companies = Company.sorted_for_list
  end
end
