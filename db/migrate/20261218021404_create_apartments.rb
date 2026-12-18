class CreateApartments < ActiveRecord::Migration[8.1]
  def change
    create_table :apartments do |t|
      t.string :number, null: false
      t.integer :operation_type, null: false, default: 0
      t.integer :status, null: false, default: 0
      t.decimal :price, precision: 10, scale: 2, null: false
      t.integer :bedrooms, null: false, default: 0
      t.integer :bathrooms, null: false, default: 0
      t.references :building, null: false, foreign_key: { on_delete: :cascade }

      t.timestamps
    end

    add_index :apartments, [ :building_id, :number ], unique: true
  end
end
