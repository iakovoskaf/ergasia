class Notification < ApplicationRecord
  belongs_to :user
  
  # Ορίζουμε ότι από προεπιλογή μια ειδοποίηση είναι αδιάβαστη (false)
  after_initialize :set_defaults

  def set_defaults
    self.read ||= false
  end
end
