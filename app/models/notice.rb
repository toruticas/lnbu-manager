class Notice < ActiveRecord::Base
  belongs_to :user

  after_initialize :init

  validates :email, :from, :notification, presence: true
  validates :email, format: { with: /\A[a-z]([\.\-]?\w+)+@[a-z]([\.\-]?\w+){2,}\Z/ }
  validates :from, length: {in: 2..255}
  validates :notification, length: {in: 30..65536}

  private
  
  def init
  	self.from ||= "Sistema Automático de Mensagens"
  	self.read ||= false
  end
end
