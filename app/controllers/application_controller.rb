class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  before_action :set_current_user
  
  allow_browser versions: :modern

  
  protected

  def after_sign_up_path_for(resource)
    chat_path # This assumes your route for ChatController#show is defined as `get '/chat', to: 'chat#show'`
  end

  private

  def set_current_user
    Thread.current[:current_user] = current_user
  end
end
