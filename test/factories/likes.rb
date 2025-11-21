# frozen_string_literal: true

FactoryBot.define do
  factory :like do
    liked_post { nil }
    liker { nil }
  end
end
