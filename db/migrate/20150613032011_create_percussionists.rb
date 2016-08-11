class CreatePercussionists < ActiveRecord::Migration
  def change
    create_table :percussionists do |t|
      t.string :name
      t.string :nickname
      t.string :ra
      t.string :instrument
      t.string :enrollment_hash
      t.attachment :enrollment_photo
      t.attachment :document
      t.string :note
      t.string :moderator_note
      t.string :analyst_note
      t.integer :regular
      t.boolean :present
      t.boolean :gender
      t.boolean :freshman
      t.string  :course

      t.references :participation, index: true, foreign_key: true

      t.timestamps null: false
    end
  end
end
