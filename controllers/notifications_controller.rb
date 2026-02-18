class NotificationsController < ApplicationController
  before_action :authenticate_user!

  def index
    # Δείξε τις ειδοποιήσεις (οι πιο πρόσφατες πρώτα)
    @notifications = current_user.notifications.order(created_at: :desc)

    # ΤΙΣ ΜΕΤΑΤΡΕΠΟΥΜΕ ΟΛΕΣ ΣΕ "ΔΙΑΒΑΣΜΕΝΕΣ"
  current_user.notifications.where(read: false).update_all(read: true)
  end
end
