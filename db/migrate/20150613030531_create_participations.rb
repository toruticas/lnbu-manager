class CreateParticipations < ActiveRecord::Migration
  def change
    create_table :participations do |t|
      t.string :name
      t.string :ca_1
      t.string :ca_2
      t.references :user, index: true, foreign_key: true
      t.references :edition, index: true, foreign_key: true
      t.references :participant, index: true, foreign_key: true

      t.timestamps null: false
    end
  end
end
