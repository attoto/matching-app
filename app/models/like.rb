class Like < ApplicationRecord
  belongs_to :sender, class_name: "User"
  belongs_to :receiver, class_name: "User"

  validate :cannot_like_self
  validate :must_be_opposite_gender
  validates :receiver_id, uniqueness: { scope: :sender_id }

  private

  def cannot_like_self
    if sender_id.present? && sender_id == receiver_id
      errors.add(:receiver, "に自分自身を指定することはできません")
    end
  end

  def must_be_opposite_gender
    return if sender.nil? || receiver.nil?

    if sender.gender == receiver.gender
      errors.add(:receiver, "には異性のユーザーを指定してください")
    end
  end
end
