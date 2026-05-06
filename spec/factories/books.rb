FactoryBot.define do
  factory :book do
    sequence(:title) { |n| "Book #{n}" }
    published_year { 2020 }
    author
  end
end
