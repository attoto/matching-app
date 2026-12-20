class AddIndexesToMessages < ActiveRecord::Migration[8.1]
  def change
    add_index :messages,
              [ :sender_id, :receiver_id, :created_at ],
              name: "index_messages_on_sender_receiver_created_at"

    add_index :messages,
              [ :receiver_id, :sender_id, :created_at ],
              name: "index_messages_on_receiver_sender_created_at"
  end
end
