class UserMailer < Devise::Mailer
  helper :application
  include Devise::Controllers::UrlHelpers
  default template_path: '/users/mailer'

  def confirmation_instructions(record, token, opts={})
    opts[:template_path] = '/users/mailer'
    opts[:subject] = 'Seja bem vindo ao INTERBATUC Manager!'
  	super
  end

  def reset_password_instructions(record, token, opts={})
    opts[:template_path] = '/users/mailer'
    opts[:subject] = 'Resete a sua senha no INTERBATUC Manager'
    super
  end
end
