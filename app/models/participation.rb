class Participation < ActiveRecord::Base
  has_paper_trail

  belongs_to :participant
  belongs_to :edition
  belongs_to :user
  has_many :percussionists

  before_save :set_name

  validates :name, :ca_1, :ca_2, :edition, :participant, presence: true
  validates :name, length: {in: 2..255}
  validates :ca_1, length: {in: 2..255}
  validates :ca_2, length: {in: 2..255}

  after_initialize :init

  private

  def init
    self.ca_1 ||= "Não Designado."
    self.ca_2 ||= "Não Designado."
    self.name ||= "nameless"
  end

  def set_name
    self.name = self.participant.name + " " + self.edition.year.to_s
  end
end
