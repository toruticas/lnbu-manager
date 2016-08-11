class Users::RegistrationsController < Devise::RegistrationsController
  before_filter :configure_account_update_params, only: [:update]

  # GET /resource/sign_up
  def new
    flash[:notice] = 'Registrations are not open yet, but please check back soon'
    redirect_to root_path
  end

  # POST /resource
  def create
    flash[:notice] = 'Registrations are not open yet, but please check back soon'
    redirect_to root_path
  end

  # GET /resource/edit
  def edit
    super
  end

  # PUT /resource
  def update
    super
  end

  # DELETE /resource
  def destroy
    flash[:notice] = 'Cancel Account are not open yet, but please check back soon'
    redirect_to root_path
  end

  # GET /resource/cancel
  # Forces the session data which is usually expired after sign
  # in to be expired now. This is useful if the user wants to
  # cancel oauth signing in/up in the middle of the process,
  # removing all OAuth session data.
  def cancel
    flash[:notice] = 'Cancel Account are not open yet, but please check back soon'
    redirect_to root_path
  end

  protected
    # You can put the params you want to permit in the empty array.
    def configure_account_update_params
      devise_parameter_sanitizer.for(:account_update) { |u|
        u.permit(:name, :nickname, :gender, :avatar, :password,
           :password_confirmation, :current_password)
      }
    end
    
    # The path used after sign up.
    # def after_sign_up_path_for(resource)
    #   super(resource)
    # end

    # The path used after sign up for inactive accounts.
    # def after_inactive_sign_up_path_for(resource)
    #   super(resource)
    # end
end
