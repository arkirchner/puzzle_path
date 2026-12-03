class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  before_action :require_session_name
  helper_method :session_name

  private

  def session_name
    session[:name]
  end

  def require_session_name
    no_store
    return if session_name.present?

    if (request.get? || request.head?) && request.fullpath.bytesize <= 512
      session[:return_to] = request.fullpath
    end
    redirect_to new_session_path, status: :see_other
  end
end
