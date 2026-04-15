class RegistrationsController < ApplicationController
  def new
  end

  def create
    email    = params[:email].to_s.downcase.strip
    username = params[:username].to_s.strip
    password = params[:password]

    if email.blank? || username.blank? || password.blank?
      flash[:alert] = "All fields are required."
      render :new and return
    end

    if User.find_by_email(email)
      flash[:alert] = "Email already taken."
      render :new and return
    end

    user = User.new(id: SecureRandom.uuid, email: email, username: username)
    user.password = password
    user.save!

    session[:user_id] = user.id
    redirect_to root_path
  end
end
