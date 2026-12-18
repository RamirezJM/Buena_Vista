class CreateBuildings < ActiveRecord::Migration[8.1]
  def change
    create_table :buildings do |t|
      t.string :name, null: false
      t.string :address, null: false
      t.references :comuna, null: false, foreign_key: true

      t.timestamps
    end
  end
end
