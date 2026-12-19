class CreateMessages < ActiveRecord::Migration[8.1]
  def change
    create_table :messages do |t|
      # 送信者
      t.references :sender,
                    null: false,
                    foreign_key: { to_table: :users }

      # 受信者
      t.references :receiver,
                    null: false,
                    foreign_key: { to_table: :users }

      # メッセージ本文
      t.text :content, null: false

      t.timestamps
    end
  end
end
