class CreateCampaigns < ActiveRecord::Migration[8.1]
  def change
    create_table :campaigns do |t|
      t.references :organization, null: false, foreign_key: true
      t.string :title, null: false
      t.text :story
      t.string :slug, null: false
      t.string :cover_image_url
      t.integer :goal_cents, null: false, default: 0
      t.integer :bonus_goal_cents

      t.timestamps
    end

    add_index :campaigns, :slug, unique: true
  end
end
