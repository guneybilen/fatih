class CreateContents < ActiveRecord::Migration[8.0]
  def change
    create_table :content do |t|
      t.string :message
      t.references :chat, foreign_key: true
      t.timestamps
    end
  end
end
