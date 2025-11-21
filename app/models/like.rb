# frozen_string_literal: true

class Like < ApplicationRecord
  belongs_to :liked_post, class_name: "Post"
  belongs_to :liker, class_name: "User"

  validates :liker_id, uniqueness: { scope: :liked_post_id, message: "has already liked this post" }

  rhino_owner :liked_post
  rhino_references [ :liked_post, :liker ]
end
