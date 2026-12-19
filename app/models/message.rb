class Message < ApplicationRecord
  # 送信者
  belongs_to :sender, class_name: "User"

  # 受信者
  belongs_to :receiver, class_name: "User"

  # メッセージ本文の必須チェック
  validates :content, presence: true

  # 自分自身へのメッセージを禁止
  validate :cannot_message_self

  private

  def cannot_message_self
    if sender_id.present? && sender_id == receiver_id
      errors.add(:receiver, "に自分自身を指定することはできません")
    end
  end
end
