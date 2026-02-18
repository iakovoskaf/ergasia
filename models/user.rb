class User < ApplicationRecord
  # 1. Ρυθμίσεις Devise με Google Login
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :omniauthable, omniauth_providers: [:google_oauth2]

  # 2. Σχέσεις για Posts (από παλιά λειτουργία)
  has_many :posts

  # 3. Σχέσεις για Φίλους (από παλιά λειτουργία)
  has_many :friendships
  has_many :friends, through: :friendships

  # 4. Σχέσεις για Μηνύματα και Ειδοποιήσεις (νέες λειτουργίες)
  has_many :messages, foreign_key: :sender_id
  has_many :received_messages, class_name: "Message", foreign_key: :receiver_id
  has_many :notifications, dependent: :destroy

  # 5. Η μέθοδος για το Google Login
  def self.from_omniauth(auth)
    # Ψάχνουμε αν υπάρχει ήδη χρήστης με αυτό το email
    user = User.find_by(email: auth.info.email)

    if user
      # Αν υπάρχει, ενημερώνουμε τα στοιχεία του
      user.update(provider: auth.provider, uid: auth.uid)
      user
    else
      # Αν δεν υπάρχει, φτιάχνουμε καινούργιο
      where(provider: auth.provider, uid: auth.uid).first_or_create do |u|
        u.email = auth.info.email
        u.password = Devise.friendly_token[0, 20]
      end
    end
  end
end