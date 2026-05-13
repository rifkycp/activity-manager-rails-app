class CreateActivities < ActiveRecord::Migration[8.1]
  def change
    create_table :activities do |t|
      t.string :title
      t.text :description
      t.date :start_date
      t.integer :status

      t.timestamps
    end
  end
end
