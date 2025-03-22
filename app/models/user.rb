
class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :friendships
  has_many :friends #, through: :friendships

  has_one_attached :avatar

  after_initialize :set_online_status

  after_find :set_online_status

  def set_online_status

    if current_user
      mark_online
    else
      mark_offline
    end
  end



  def create_friendship(friend_id:, status:)
    Friendship.create(user_id: current_user.id, friend_id: User.find_by(email: friend), status: status)
  end

  private


    def current_user
      Thread.current[:current_user]
    end

    def mark_online
      update(online_status: true)
    end

    def mark_offline
      update(online_status: false)
    end
  
end
