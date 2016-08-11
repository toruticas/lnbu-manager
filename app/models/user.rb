class User < ActiveRecord::Base
  has_paper_trail
  
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable and :omniauthable
  devise :database_authenticatable, :registerable, :confirmable,
         :recoverable, :rememberable, :trackable, :validatable

  has_many :participations
  has_many :notices

  before_validation :generate_random_password, on: :create
  after_create :create_welcome_message

  has_attached_file :avatar,
    :default_url => "user-default.png",
    :size => { :in => 0..1.megabytes },
    :styles => {
      :large=>"600x600>",
      :thumb=>"150x150>"
    },
    :hash_secret => "user_:id",
    :path => "/users/:style/:hash.:extension",
    :url => ':s3_domain_url'

  validates_attachment_content_type :avatar, :content_type => /\Aimage\/.*\Z/

  validates :name, :role, presence: true
  validates :name, length: {in: 3..255}
  validates :nickname, length: {in: 0..255}

  def avatar_thumb_url
    avatar(:thumb)
  end

  def avatar_large_url
    avatar(:large)
  end
  
  def last_participation
    begin
      self.participations.last.participant
    rescue Exception => e
      return nil
    end
  end

  def is_admin?
    self.role==0 ? true : false
  end

  def is_moderator?
    self.role<=1 ? true : false
  end

  def is_analyst?
    self.role<=2 ? true : false
  end

  def gender_enum
    [ [ 'Masculino', false ], [ 'Feminino', true ] ]
  end

  def role_enum
    [ [ 'Administrador', 0 ], [ 'Moderador', 1 ], [ 'Analista', 2 ], [ 'Usuário', 10 ] ]
  end

  private
  
  def generate_random_password
    self.password ||= Devise.friendly_token.first(8)
    self.role ||= 10
    self.gender ||= 0
  end

  def create_welcome_message
    self.notices.create(
      :notification => "Seja Bem Vindo ao Interbatuc Manager!",
      :read => false
    )
  end
end
