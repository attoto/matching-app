class CreateLikes < ActiveRecord::Migration[8.1]
  def change
    create_table :likes do |t|
      t.references :sender,
                    null: false,
                    foreign_key: { to_table: :users }

      t.references :receiver,
                    null: false,
                    foreign_key: { to_table: :users }

      t.timestamps
    end

    add_index :likes, [ :sender_id, :receiver_id ], unique: true
  end
end
