
class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :nickname
      t.string :email, null: false
      t.string :password_digest
      t.string :gender
      t.date :birthday
      t.string :prefecture
      t.text :introduction

      t.timestamps
    end

    add_index :users, :email, unique: true
  end
end
