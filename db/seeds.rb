User.create(
  :email => "toruticas@gmail.com",
  :name => "Rafael Mariano",
  :nickname => "Olinda",
  :password => "12345678",
  :gender => true
)

User.last.confirm

Edition.create(
  :title => "Interbatuc 2016",
  :year => 2016,
  :abstract => "Resumo do Interbatuc 2016",
  :description => "Descrição do Interbatuc 2016",
  :limit_date => (DateTime.now + 3.months),
  :finished => false
)

Participant.create(
  [
    {
      :name => "GAPeria CAASO",
      :university => "Universidade de São Paulo - São Carlos",
      :avatar => File.open("public/seeds/gaperia.png", "rb")
     },
     {
      :name => "Percursão",
      :university => "Unicamp - Liga das Engenharias",
      :avatar => File.open("public/seeds/percursao.jpg", "rb")
     },
     {
      :name => "Valorosa",
      :university => "Unicamp - Computação",
      :avatar => File.open("public/seeds/valorosa.jpg", "rb")
     },
     {
      :name => "Estouro",
      :university => "Universidade de São Paulo - Direito-RP",
      :avatar => File.open("public/seeds/estouro.jpg", "rb")
     },
     {
      :name => "Doroteia",
      :university => "Universidade de São Paulo - Farma-RP",
      :avatar => File.open("public/seeds/doroteia.jpg", "rb")
     },
  ]
)

Participant.all.each do |participant|
  Participation.create(
    :participant => participant,
    :edition => Edition.first
  )
end

Participation.first.update(:user=>User.first)

Percussionist.create(
  [
    {
      :name => "Rafael Mariano",
      :nickname => "Olinda",
      :ra => "7564023",
      :course => "Engenharia de Computação",
      :instrument => "Caixa",
      :enrollment_hash => "XXXX-YYYY-ZZZZ-WWWW",
      :enrollment_photo => File.open("public/seeds/exemplo-matricula.pdf", "rb"),
      :document => File.open("public/seeds/exemplo-rg.jpg", "rb"),
      :participation => Participation.first
    }
  ]
)
