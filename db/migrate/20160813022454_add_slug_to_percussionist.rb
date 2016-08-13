class AddSlugToPercussionist < ActiveRecord::Migration
  def change
    add_column :percussionists, :slug, :string
    add_index :percussionists, :slug, unique: true
  end
end
