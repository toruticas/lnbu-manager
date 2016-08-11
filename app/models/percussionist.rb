class Percussionist < ActiveRecord::Base
  has_paper_trail

  belongs_to :participation

  after_initialize :init

  has_attached_file :document,
    :default_url => "/images/default.png",
    :size => { :in => 0..1.megabytes },
    :styles => {
      :large=> ["1000x1000>", :jpg],
      :thumb=> ["100x100>", :jpg]
    },
    :path => "/percussionist/:participation_name/documents/:style/:ra.:extension",
    :url => ':s3_domain_url'

  validates_attachment_content_type :enrollment_photo, :content_type => ['image/jpeg', 'image/png', 'application/pdf']

  has_attached_file :enrollment_photo,
    :default_url => "/images/default.png",
    :size => { :in => 0..1.megabytes },
    :styles => {
      :large=> ["1000x1000>", :jpg],
      :thumb => ["100x100>", :jpg]
    },
    :path => "/percussionist/:participation_name/enrollment/:style/:ra.:extension",
    :url => ':s3_domain_url'

  validates_attachment_content_type :enrollment_photo, :content_type => ['image/jpeg', 'image/png', 'application/pdf']

  validates :name, :ra, :participation, :course, presence: true
  validates :name, length: {in: 3..255}
  validates :nickname, length: {in: 0..255}
  validates :ra, length: {in: 2..255}
  validates :course, length: {in: 2..255}
  validates :instrument, length: {in: 0..255}
  validates :enrollment_hash, length: {in: 0..255}
  validates :note, length: {in: 0..255}
  validates :moderator_note, length: {in: 0..255}
  validates :analyst_note, length: {in: 0..255}

  def participant_name
    self.participation.participant.name
  end

  def participation_name
    self.participation.name
  end

  def barcode
    self.participation.edition.year.to_s +
    self.participation.participant.id.to_s.rjust(3, "0") +
    self.id.to_s.rjust(6, "0")
  end

  def enrollment_photo_url_large
    self.enrollment_photo.url(:large)
  end

  def enrollment_photo_url_thumb
    self.enrollment_photo.url(:thumb)
  end

  def document_url_large
    self.document.url(:large)
  end
  def document_url_thumb
    self.document.url(:thumb)
  end

  private

  def init
    self.nickname ||= ""
    self.instrument ||= ""
    self.enrollment_hash ||= ""
    self.note ||= ""
    self.moderator_note ||= "Sem anotações do moderador."
    self.analyst_note ||= "Sem anotações do analista."
    self.regular ||= 2
    self.present ||= false
    self.gender ||= false
    self.freshman ||= false
  end
end
