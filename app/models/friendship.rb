class Friendship < ApplicationRecord
  belongs_to :user
  belongs_to :friend, class_name: 'User'

  valiadates :status, inclusion: { in: ['pending', 'accepted', 'declined'] }
  validates :friend, uniqueness: { scope: :user }
  validate :not_self  

  def not_self
    if friend.id == self.id
      errors.add(:frienmd.id, "Error in User model. friend.id cannot refer to itself.")
    end
  end

end
