class User < ApplicationRecord
  PREFECTURES = %w[
    北海道
    青森県 岩手県 宮城県 秋田県 山形県 福島県
    茨城県 栃木県 群馬県 埼玉県 千葉県 東京都 神奈川県
    新潟県 富山県 石川県 福井県 山梨県 長野県
    岐阜県 静岡県 愛知県 三重県
    滋賀県 京都府 大阪府 兵庫県 奈良県 和歌山県
    鳥取県 島根県 岡山県 広島県 山口県
    徳島県 香川県 愛媛県 高知県
    福岡県 佐賀県 長崎県 熊本県 大分県 宮崎県 鹿児島県 沖縄県
  ].freeze

  has_secure_password

  # 自分が送ったいいね
  has_many :sent_likes,
           class_name: "Like",
           foreign_key: "sender_id",
           dependent: :destroy

  # 自分が受け取ったいいね
  has_many :received_likes,
           class_name: "Like",
           foreign_key: "receiver_id",
           dependent: :destroy

  # 自分がuser側として登録されているマッチング
  has_many :matches,
           class_name: "Match",
           foreign_key: "user_id",
           dependent: :destroy

  # 自分がmatched_user側として登録されているマッチング
  has_many :matched_matches,
           class_name: "Match",
           foreign_key: "matched_user_id",
           dependent: :destroy

  # 自分が送信したメッセージ
  has_many :sent_messages,
           class_name: "Message",
           foreign_key: "sender_id",
           dependent: :destroy

  # 自分が受信したメッセージ
  has_many :received_messages,
           class_name: "Message",
           foreign_key: "receiver_id",
           dependent: :destroy

  validates :nickname, presence: true

  validates :email, presence: true,
                    uniqueness: true,
                    format: { with: URI::MailTo::EMAIL_REGEXP }

  validates :gender, presence: true,
                     inclusion: { in: %w[男性 女性] }

  validates :birthday, presence: true

  validates :prefecture, presence: true,
                         inclusion: { in: PREFECTURES }

  validates :password, length: { minimum: 8 }, allow_nil: true
end
