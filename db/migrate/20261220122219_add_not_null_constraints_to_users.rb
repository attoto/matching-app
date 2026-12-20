class AddNotNullConstraintsToUsers < ActiveRecord::Migration[8.1]
  def change
    change_column_null :users, :nickname, false
    change_column_null :users, :password_digest, false
    change_column_null :users, :gender, false
    change_column_null :users, :birthday, false
    change_column_null :users, :prefecture, false
  end
end
