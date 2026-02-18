class UsersController < ApplicationController
  before_action :authenticate_user!

  def index
    # Δείξε όλους τους χρήστες εκτός από εμένα
    @users = User.where.not(id: current_user.id)
  end

  # Μέθοδος για προσθήκη φίλου
  def add_friend
    @friend = User.find(params[:id])
    current_user.friendships.create(friend: @friend)
    redirect_to users_index_path, notice: "Ο χρήστης προστέθηκε στις επαφές!"
  end
end