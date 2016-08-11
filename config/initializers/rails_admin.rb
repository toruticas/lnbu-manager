RailsAdmin.config do |config|
  config.main_app_name = ["LNBU", "Manager"]
  config.main_app_name = Proc.new { |controller| [ "LNBU", "Manager" ] }

  config.authenticate_with do
    warden.authenticate! scope: :user
  end
  config.current_user_method(&:current_user)

  config.audit_with :paper_trail, 'User', 'PaperTrail::Version' # PaperTrail < 3.0.0

  config.excluded_models = ["Support"]

  config.authorize_with do
    redirect_to main_app.root_path unless warden.user.is_admin?
  end

  config.model 'Participation' do
    edit do
      exclude_fields :name
    end
  end

  config.model 'User' do
    edit do
      exclude_fields :password, :password_confirmation, :reset_password_token,
      :reset_password_sent_at, :remember_created_at, :sign_in_count,
      :current_sign_in_at, :last_sign_in_at, :current_sign_in_ip,
      :last_sign_in_ip, :confirmation_token, :confirmed_at,
      :confirmation_sent_at, :unconfirmed_email, :versions, :notices
    end
    list do
      exclude_fields :reset_password_token, :reset_password_sent_at,
                     :remember_created_at, :confirmation_token
    end
  end

  config.actions do
    dashboard
    index
    new
    export
    history_index
    bulk_delete
    show
    edit
    delete
    history_show
    show_in_app
  end
end
