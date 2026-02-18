class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  before_action :set_notifications_count

def set_notifications_count
  if user_signed_in?
    @unread_count = current_user.notifications.where(read: false).count
  end
end

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes
end
