# frozen_string_literal: true

FactoryBot.define do
  factory :post do
    content { "MyText" }
    author { nil }
    organization { nil }
  end
end
