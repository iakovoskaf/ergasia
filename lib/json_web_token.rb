class JsonWebToken
  # Το μυστικό κλειδί της εφαρμογής
  SECRET_KEY = Rails.application.secret_key_base.to_s

  # Φτιάχνει το token (Encode)
  def self.encode(payload, exp = 24.hours.from_now)
    payload[:exp] = exp.to_i
    JWT.encode(payload, SECRET_KEY)
  end

  # Διαβάζει το token (Decode)
  def self.decode(token)
    decoded = JWT.decode(token, SECRET_KEY)[0]
    HashWithIndifferentAccess.new decoded
  rescue
    nil
  end
end