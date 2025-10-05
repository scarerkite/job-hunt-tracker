class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  if Rails.env.production?
    http_basic_authenticate_with(
      name: ENV["BASIC_AUTH_USERNAME"],
      password: ENV["BASIC_AUTH_PASSWORD"]
    )
  end
end
