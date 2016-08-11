class CreateEditions < ActiveRecord::Migration
  def change
    create_table :editions do |t|
      t.string :title
      t.integer :year
      t.string :abstract
      t.text :description
      t.datetime :limit_date
      t.boolean :finished

      t.attachment :banner

      t.timestamps null: false
    end
  end
end
