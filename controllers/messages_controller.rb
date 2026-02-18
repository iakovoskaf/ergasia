class MessagesController < ApplicationController
  before_action :authenticate_user!

  def index
    # Βρες τα μηνύματα που έλαβα
    @messages = current_user.received_messages.order(created_at: :desc)
  end

  def create
  @message = Message.new(message_params)
  @message.sender = current_user

  if @message.save
    # Δημιουργία ειδοποίησης (Λειτουργία 5)
   Notification.create(user_id: @message.receiver_id, content: "🔔 Έχετε ένα νέο μήνυμα από τον χρήστη #{current_user.email}", read: false)
    redirect_back(fallback_location: root_path, notice: "Το μήνυμα στάλθηκε!")
  else
    redirect_back(fallback_location: root_path, alert: "Αποτυχία αποστολής.")
  end
end

  private

  def message_params
    params.require(:message).permit(:body, :receiver_id)
  end
end
