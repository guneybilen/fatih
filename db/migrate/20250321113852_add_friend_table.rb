class AddFriendTable < ActiveRecord::Migration[8.0]
  create_table :friends do |t|
    t.references :user, null: false, foreign_key: true
    t.timestamps
  end
end
