class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  def score
  @letters = params[:letters].split
  @word = params[:word]
  raise
end

end
