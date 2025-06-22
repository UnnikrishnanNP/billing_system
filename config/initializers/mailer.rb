Rails.application.configure do
  # Configure ActionMailer for development
  if Rails.env.development?
    config.action_mailer.delivery_method = :file
    config.action_mailer.file_settings = { location: Rails.root.join('tmp', 'mail') }
  end
  
  # For testing email delivery in development, you can use:
  # gem 'letter_opener' and set delivery_method to :letter_opener
end