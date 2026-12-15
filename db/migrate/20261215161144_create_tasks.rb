class CreateTasks < ActiveRecord::Migration[8.1]
  def change
    create_table :tasks do |t|
      t.string :title, null: false
      t.text :description
      t.boolean :done, null: false, default: false
      t.references :project, null: false, foreign_key: true

      t.timestamps
    end
  end
end
