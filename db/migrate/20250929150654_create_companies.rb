class CreateCompanies < ActiveRecord::Migration[8.0]
  def change
    create_table :companies do |t|
      t.string :name, null: false
      t.string :website, null: false
      t.string :careers_url, null: false
      t.boolean :favourite, default: false
      t.datetime :last_checked_at
      t.boolean :currently_hiring, default: false
      t.date :job_spotted_at
      t.decimal :glassdoor_rating, precision: 2, scale: 1
      t.string :tech_stack
      t.string :size
      t.integer :remote, default: 0
      t.text :why_interested
      t.text :general_notes
      t.text :application_notes

      t.timestamps
    end

    add_index :companies, [ :favourite, :last_checked_at ]
  end
end
