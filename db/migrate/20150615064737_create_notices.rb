class CreateNotices < ActiveRecord::Migration
  def change
    create_table :notices do |t|
      t.text :notification
      t.string :from
      t.string :email
      t.references :user, index: true, foreign_key: true
      t.boolean :read

      t.timestamps null: false
    end
  end
end
