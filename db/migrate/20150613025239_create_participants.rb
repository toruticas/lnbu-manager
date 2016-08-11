class CreateParticipants < ActiveRecord::Migration
  def change
    create_table :participants do |t|
      t.string :name
      t.string :university
      t.string :contact
      t.text :description

      t.attachment :avatar

      t.timestamps null: false
    end
    add_index :participants, [:name], :unique => true
  end
end
