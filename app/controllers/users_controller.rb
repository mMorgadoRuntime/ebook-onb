class UsersController < ApplicationController
  before_action :set_user, only: [ :edit, :update, :destroy ]

  def index
    @users = User.all
  end

  def show
    user = User.find_by(id: session[:user_id])

    if user
      render json: user.to_json(include: { purchases: { include: :ebook } })
    else
      redirect_to root_path, alert: "You must be logged in to view your profile."
    end
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    @user.role = "buyer"

    if @user.save
      redirect_to @user, notice: "User was successfully created."
    else
      render :new, status: :unprocessable_entity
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
    @user.destroy
    redirect_to users_url, notice: "User was successfully destroyed."
  end

  private

  def user_params
    params.require(:user).permit(:username, :password, :pasword_confirmation, :role)
  end

  def set_user
    @user = User.find(params[:id])
  end
end
