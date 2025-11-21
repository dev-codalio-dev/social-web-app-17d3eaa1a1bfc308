# frozen_string_literal: true

class Follow < ApplicationRecord
  belongs_to :organization
  belongs_to :follower_user, class_name: "User", foreign_key: "follower_id"
  belongs_to :followed_user, class_name: "User", foreign_key: "following_id"

  validates :follower_user_id, uniqueness: { scope: :followed_user_id, message: "already follows this user" }
  validates :follower_user_id, exclusion: { in: ->(follow) { [ follow.followed_user_id ] }, message: "cannot follow themselves" }

  rhino_owner :organization
  rhino_references [ :organization, :follower_user, :followed_user ]
end
