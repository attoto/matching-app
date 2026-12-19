class Match < ApplicationRecord
  belongs_to :user
  belongs_to :matched_user, class_name: "User"

  before_validation :normalize_user_order

  validates :matched_user_id, uniqueness: { scope: :user_id }

  validate :cannot_match_self

  # 相互にいいねしている場合にマッチングを作成する
  def self.create_if_mutual!(user, matched_user)
    return unless Like.exists?(sender: user, receiver: matched_user)
    return unless Like.exists?(sender: matched_user, receiver: user)

    first_id, second_id = [ user.id, matched_user.id ].sort

    find_or_create_by!(
      user_id: first_id,
      matched_user_id: second_id
    )
  end

  # ログインユーザーから見たマッチング相手を取得する
  def other_user(current_user)
    if user_id == current_user.id
      matched_user
    else
      user
    end
  end

  private

  # ユーザーIDの小さい方をuser_idに統一する
  def normalize_user_order
    return if user_id.blank? || matched_user_id.blank?

    if user_id > matched_user_id
      self.user_id, self.matched_user_id =
        matched_user_id, user_id
    end
  end

  # 自分自身とのマッチングを禁止する
  def cannot_match_self
    if user_id.present? && user_id == matched_user_id
      errors.add(:matched_user, "に自分自身を指定することはできません")
    end
  end
end
