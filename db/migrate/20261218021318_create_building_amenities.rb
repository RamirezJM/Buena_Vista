class CreateBuildingAmenities < ActiveRecord::Migration[8.1]
  def change
    create_table :building_amenities do |t|
      t.references :building, null: false, foreign_key: true
      t.references :amenity, null: false, foreign_key: true

      t.timestamps
    end

    add_index :building_amenities, [ :building_id, :amenity_id ], unique: true
  end
end
