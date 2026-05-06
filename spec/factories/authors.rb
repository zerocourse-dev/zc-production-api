FactoryBot.define do
  factory :author do
    sequence(:name) { |n| "Author #{n}" }
    bio { "A celebrated author." }
  end
end
