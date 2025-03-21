class ChatController < ApplicationController
    def show
        @chat = Chat.find_or_create_by(id: params[:id]) # Look for an existing chat by ID
    
        if @chat.nil?
          @message = Content.create(message: params[:message], chat_id: @chat.id)
          redirect_to @chat
        end
    end
end
