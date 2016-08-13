class Participant < ActiveRecord::Base
  extend FriendlyId
  friendly_id :name, use: :slugged

  has_paper_trail

  has_many :participations

  after_initialize :init

  has_attached_file :avatar,
    :default_url => "img-default.jpg",
    :size => { :in => 0..1.megabytes },
    :styles => {
      :large=>"600x600>",
      :thumb=>"150x150>"
    },
    :hash_secret => "participant_:id",
    :path => "/participants/:style/:slug.:extension",
    :url => ':s3_domain_url'

  validates_attachment_content_type :avatar, :content_type => /\Aimage\/.*\Z/

  validates :name, :university, :contact, :description, :avatar, presence: true
  validates :name, length: {in: 2..255}, uniqueness: true
  validates :university, length: {in: 2..255}
  validates :contact, length: {in: 2..255}
  validates :description, length: {in: 10..65536}

  def avatar_thumb_url
    avatar(:thumb)
  end

  def avatar_large_url
    avatar(:large)
  end

  private

  def init
    self.description ||= "Não há descrição no momento."
    self.contact ||= "Contato não informado."
  end
end
