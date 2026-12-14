class ReservationGuests < ActiveRecord::Migration[7.2]
  # The people invited to a reservation, by email: the calendar-sync service
  # adds them to the Outlook event of the space as attendees, after the person
  # who reserved it. Empty for every reservation without guests.

  def up
    execute <<~SQL
      ALTER TABLE reservations
        ADD COLUMN guest_emails text[] DEFAULT '{}'::text[] NOT NULL;
    SQL
  end

  def down
    execute <<~SQL
      ALTER TABLE reservations DROP COLUMN guest_emails;
    SQL
  end
end
