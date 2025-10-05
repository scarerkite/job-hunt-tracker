module CompaniesHelper
  def sanitize_url(url)
    return "#" if url.blank?

    # Only allow http and https URLs
    uri = URI.parse(url)
    %w[http https].include?(uri.scheme) ? url : "#"
  rescue URI::InvalidURIError
    "#"
  end
end
