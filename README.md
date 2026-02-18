# README

# Todo API Project - Εργασία Εξαμήνου

Αυτή είναι η υλοποίηση του REST API για διαχείριση λιστών (Todos/Items).
Η εφαρμογή αναπτύχθηκε με **Ruby on Rails**, ακολουθεί τη μεθοδολογία **TDD** και διαθέτει τεκμηρίωση **Swagger**.

##  Οδηγίες Εκτέλεσης

1. **Εγκατάσταση:**
   ```bash
   bundle install
Προετοιμασία Βάσης:

Bash
rails db:migrate
rails db:test:prepare
Εκκίνηση Server:

Bash
rails server
🧪 Πώς τρέχουν τα Tests (TDD)
Για να επιβεβαιώσετε ότι όλα λειτουργούν σωστά (Signup, Login, CRUD):

Bash
bundle exec rspec
Αποτέλεσμα: 0 failures (Όλα πράσινα).
