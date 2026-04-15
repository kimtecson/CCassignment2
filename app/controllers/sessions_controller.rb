class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by_email(params[:email].to_s.downcase.strip)

    if user && user.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to root_path
    else
      flash[:alert] = "Invalid email or password."
      render :new
    end
  end

  def destroy
    session.delete(:user_id)
    redirect_to login_path
  end
end
