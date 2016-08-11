class Edition < ActiveRecord::Base
  has_paper_trail

  has_many :participations

  after_initialize :init

  has_attached_file :banner,
    :default_url => "/images/default.png",
    :size => { :in => 0..1.megabytes },
    :styles => {
      :large=>"600x600>",
      :thumb=>"150x150>"
    },
    :hash_secret => "edition_:id",
    :path => '/editions/:style/:hash.:extension',
    :url => ':s3_domain_url'

  validates_attachment_content_type :banner, :content_type => /\Aimage\/.*\Z/

  validates :title, :year, :abstract, :description, presence: true
  validates :title, length: {in: 2..255}, uniqueness: true
  validates :abstract, length: {in: 2..255}
  validates :description, length: {in: 10..65536}

  def banner_large_url
    banner(:large)
  end

  def banner_thumb_url
    banner(:thumb)
  end

  private

  def init
    self.description ||= "Não há descrição no momento."
    self.finished ||= false
  end
end
