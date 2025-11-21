# frozen_string_literal: true

class Comment < ApplicationRecord
  belongs_to :post_item, class_name: "Post"
  belongs_to :commenter, class_name: "User"

  validates :comment_text, presence: true

  rhino_owner :post_item
  rhino_references [ :post_item, :commenter ]
end
