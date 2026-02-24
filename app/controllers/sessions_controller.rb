class SessionsController < ApplicationController
  def create
    user = User.find_by(username: params[:username])

    if !user&.enabled
      flash.now[:alert] = "Your account has been disabled."
      return render :new, status: :forbidden
    end

    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to root_path, notice: "Logged in successfully."
    else
      flash.now[:alert] = "Invalid username or password."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session.delete(:user_id)
    redirect_to root_path, notice: "Logged out successfully."
  end
end
