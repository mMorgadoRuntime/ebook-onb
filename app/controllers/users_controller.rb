class UsersController < ApplicationController
  before_action :set_user, only: [ :edit, :update ]
  before_action :require_login, except: [ :new, :create, :edit_password, :change_password ]

  def index
    @users = User.all
  end

  def show
    user = User.find_by(id: session[:user_id])
    render json: user.to_json(include: { purchases: { include: :ebook } })
  end

  def new
    @user = User.new
  end

  def create
    ActiveRecord::Base.transaction do
      @user = User.new(user_params)
      @user.role = "buyer"
      @user.password_updated_at = Time.current

      if @user.save
        Notification.new(
          user_id: @user.id,
          message: "Welcome to our ebook marketplace, #{@user.username}! Your account has been successfully created."
        ).save

        redirect_to root_path, notice: "User was successfully created."
      else
        render :new, status: :unprocessable_entity
      end
    end
  end

  def edit
  end

  def update
    if @user.update(user_params)
      redirect_to @user, notice: "User was successfully updated."
    else
      render :edit
    end
  end

  def destroy
      @user.enabled = false
      @user.save

      redirect_to root_path, notice: "User was successfully destroyed."
  end

  def edit_password
  end

  def change_password
    @user = User.find_by(username: params[:username])

    unless @user
      flash.now[:alert] = "User not found."
      return render :edit_password, status: :unprocessable_entity
    end

    if @user.update(password: params[:new_password], password_confirmation: params[:new_password_confirmation], password_updated_at: Time.current)
      redirect_to root_path, notice: "Password was successfully updated."
    else
      flash.now[:alert] = "Failed to update password. Please check the errors. #{ @user.errors.full_messages.join(", ") }"
      render :edit_password, status: :unprocessable_entity
    end
  end


  private

  def user_params
    params.require(:user).permit(:username, :password, :pasword_confirmation, :role, :avatar)
  end

  def set_user
    @user = current_user
  end
end
