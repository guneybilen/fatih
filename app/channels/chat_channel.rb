class ChatChannel < ApplicationCable::Channel
  def subscribed
    # stream_from "some_channel"
    stream_from "chat_channel_#[params[:chat_id]]"
  end

  def unsubscribed
    # Any cleanup needed when channel is unsubscribed
    Message.create(content: data['message'], user_id: current_user.id,
     chat_id: params[:chat_id])
  end

  def speak(data)
    message = Message.create!(
      content: data['message'],
      user_id: current_user.id,
      chat_id: params[:chat_id]
    )
  
    ActionCable.server.broadcast(
      "chat_channel_#{params[:chat_id]}",
      { user: current_user.name, message: message.content }
    )
  end
  
  
end
