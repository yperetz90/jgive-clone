class CreateDonations < ActiveRecord::Migration[8.1]
  def change
    create_table :donations do |t|
      t.references :campaign, null: false, foreign_key: true
      t.integer :amount_cents, null: false
      t.string :frequency, null: false, default: "one_time"
      t.string :display_preference, null: false, default: "full_name"
      t.string :donor_name
      t.text :dedication
      t.string :status, null: false, default: "pending"

      t.timestamps
    end

    # Supports aggregating amount_raised / donors_count per campaign by status.
    add_index :donations, [:campaign_id, :status]
  end
end
