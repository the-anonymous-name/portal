class CreateBills < ActiveRecord::Migration[8.1]
  def change
    create_table :bills do |t|
      t.decimal :amount, precision: 10, scale: 2, null: false
      t.integer :bill_type, null: false
      t.integer :status, null: false, default: 0
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
