class AddSlugToParticipation < ActiveRecord::Migration
  def change
    add_column :participations, :slug, :string
    add_index :participations, :slug, unique: true
  end
end
