class UsersController < ApplicationController

	before_action :require_signin, except: [:new, :create]
	before_action :require_correct_user, only: [:edit, :update, :destroy]

	def index
		@users = User.all
	end

	def show
		find_user
		@registrations = @user.registrations
		@liked_events = @user.liked_events
	end

	def new
		@user = User.new
	end

	def create
		@user = User.new(user_params)
		if @user.save
			session[:user_id] = @user.id
			redirect_to @user, notice: 'User was successfully created.'
		else
			render :new, status: :unprocessable_entity
		end
	end

	def edit
		find_user
	end

	def update
		find_user
		if @user.update(user_params)
			redirect_to @user, notice: 'User was successfully updated.'
		else
			render :edit, status: :unprocessable_entity
		end
	end

	def destroy
		find_user
		if @user.destroy
			session[:user_id] = nil
			redirect_to events_url,
			            status: :see_other,
			            alert: 'User was successfully deleted.'
		else
			render status: :unprocessable_entity
		end
	end

	private

	def require_correct_user
		find_user
		redirect_to root_url, status: :see_other unless current_user?(@user)

	end

	def user_params
		params.require(:user).permit(:name, :email, :password, :password_confirmation)
	end

	def find_user
		@user = User.find(params[:id])
	end
end
