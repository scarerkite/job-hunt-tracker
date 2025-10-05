class RemoveWhyInterested < ActiveRecord::Migration[8.0]
  def change
    remove_column :companies, :why_interested
  end
end
