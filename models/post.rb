class Post < ApplicationRecord
  belongs_to :user

  # Αυτή η μέθοδος ψάχνει στη βάση
  def self.search(term)
    if term
      # Ψάχνουμε αν ο τίτλος Ή η κατηγορία περιέχει τη λέξη που έγραψε ο χρήστης
      where("title LIKE ? OR category LIKE ?", "%#{term}%", "%#{term}%")
    else
      # Αν δεν έγραψε τίποτα, φέρτα όλα
      all
    end
  end
end