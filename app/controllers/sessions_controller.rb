class SessionsController < ApplicationController
  NAME_LENGTH = 80
  skip_before_action :require_session_name, only: %i[new create]

  def new
  end

  def create
    name = params.permit(:name)[:name].to_s.strip
    if name.present? && name.length <= NAME_LENGTH && !name.match?(/[[:cntrl:]]/)
      return_to = session[:return_to]
      reset_session
      session[:name] = name
      redirect_to url_from(return_to) || root_path, status: :see_other
    else
      flash.now[:alert] = "Enter a name of up to #{NAME_LENGTH} characters."
      render :new, status: :unprocessable_content
    end
  end

  def destroy
    reset_session
    redirect_to new_session_path, status: :see_other
  end
end
