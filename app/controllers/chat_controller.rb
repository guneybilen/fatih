class ChatController < ApplicationController
  def show
    @chat = Chat.find_by(id: params[:id]) || Chat.new(id: params[:id])


    
    @online_friends = current_user.friends #.where(online_status: true)
    puts "+++++++++++++++++++++ #{@online_friends.inspect} ++++++++++++++++++++++"
    if @chat.nil?
      @messages = Content.create(message: params[:message], chat_id: @chat.id) ||
                  []
      redirect_to @chat
    end
  end
end
