class AuthenticationController < ApplicationController
  # POST /auth/login
  skip_before_action :authorize_request, only: [:login, :logout]
  def login
    # Ψάχνουμε τον χρήστη με το email
    @user = User.find_by(email: params[:email])

    # Αν υπάρχει και ο κωδικός είναι σωστός
    if @user && @user.authenticate(params[:password])
      # Φτιάχνουμε το κλειδί (token)
      token = JsonWebToken.encode(user_id: @user.id)
      render json: { token: token, message: 'Login successful' }, status: :ok
    else
      render json: { error: 'Unauthorized' }, status: :unauthorized
    end
  end
  
  # GET /auth/logout
  def logout
     render json: { message: 'Logged out successfully' }, status: :ok
  end
end