
class Friendship < ApplicationRecord
  belongs_to :user
  belongs_to :friend #, class_name: 'User'

  validates :status, inclusion: { in: ['pending', 'accepted', 'declined'] }
  validates :friend, uniqueness: { scope: :user }
  validate :not_self  

  def not_self
    if friend.id == user.id
      errors.add(:friend, "cannot refer to the same user.")
    end
  end

end
