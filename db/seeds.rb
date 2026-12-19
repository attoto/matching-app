unless Rails.env.development?
  raise "このSeedsは開発環境専用です。"
end

users = [
  {
    nickname: "テスト男性1",
    email: "test_male1@example.com",
    password: "password123",
    gender: "男性",
    birthday: Date.new(1998, 4, 20),
    prefecture: "東京都",
    introduction: "休日は映画鑑賞を楽しんでいます。"
  },
  {
    nickname: "テスト男性2",
    email: "test_male2@example.com",
    password: "password123",
    gender: "男性",
    birthday: Date.new(1997, 8, 10),
    prefecture: "大阪府",
    introduction: "旅行と食べ歩きが好きです。"
  },
  {
    nickname: "テスト男性3",
    email: "test_male3@example.com",
    password: "password123",
    gender: "男性",
    birthday: Date.new(1999, 2, 15),
    prefecture: "千葉県",
    introduction: "休日はスポーツを楽しんでいます。"
  },
  {
    nickname: "テスト男性4",
    email: "test_male4@example.com",
    password: "password123",
    gender: "男性",
    birthday: Date.new(1996, 11, 5),
    prefecture: "神奈川県",
    introduction: "カフェ巡りが趣味です。"
  },
  {
    nickname: "テスト男性5",
    email: "test_male5@example.com",
    password: "password123",
    gender: "男性",
    birthday: Date.new(2000, 6, 25),
    prefecture: "埼玉県",
    introduction: "音楽を聴くことが好きです。"
  },
  {
    nickname: "テスト女性1",
    email: "test_female1@example.com",
    password: "password123",
    gender: "女性",
    birthday: Date.new(1998, 3, 12),
    prefecture: "東京都",
    introduction: "カフェでゆっくり過ごすのが好きです。"
  },
  {
    nickname: "テスト女性2",
    email: "test_female2@example.com",
    password: "password123",
    gender: "女性",
    birthday: Date.new(1997, 7, 8),
    prefecture: "大阪府",
    introduction: "旅行や温泉が好きです。"
  },
  {
    nickname: "テスト女性3",
    email: "test_female3@example.com",
    password: "password123",
    gender: "女性",
    birthday: Date.new(1999, 5, 18),
    prefecture: "千葉県",
    introduction: "読書と映画鑑賞が趣味です。"
  },
  {
    nickname: "テスト女性4",
    email: "test_female4@example.com",
    password: "password123",
    gender: "女性",
    birthday: Date.new(1996, 9, 22),
    prefecture: "神奈川県",
    introduction: "美味しいものを食べるのが好きです。"
  },
  {
    nickname: "テスト女性5",
    email: "test_female5@example.com",
    password: "password123",
    gender: "女性",
    birthday: Date.new(2000, 1, 30),
    prefecture: "埼玉県",
    introduction: "散歩やショッピングが好きです。"
  }
]

users.each do |user_attributes|
  User.find_or_create_by!(email: user_attributes[:email]) do |user|
    user.assign_attributes(user_attributes)
  end
end

puts "#{users.length}人分のSeedsを処理しました。"
