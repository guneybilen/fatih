class Friendship < ApplicationRecord
  belongs_to :user
  belongs_to :friend, class_name: 'User'

  valiadates :status, inclusion: { in: ['pending', 'accepted', 'declined'] }
  validates :friend, uniqueness: { scope: :user }
  validate :not_self  
  
end
