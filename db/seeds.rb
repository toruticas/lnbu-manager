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
      :avatar => File.open("public/seeds/GAPeria.png", "rb")
     },
     {
      :name => "Doroteia",
      :university => "Universidade de São Paulo - Farma-RP",
      :avatar => File.open("public/seeds/Dorotéia.png", "rb")
     },
     {
      :name => "Percursão",
      :university => "Unicamp - Liga das Engenharias",
      :avatar => File.open("public/seeds/PercUrsão.png", "rb")
     },
     {
      :name => "Estouro",
      :university => "Universidade de São Paulo - Direito-RP",
      :avatar => File.open("public/seeds/Estouro.png", "rb")
     },
     {
       :name => "Bandida",
       :university => "Não definido",
       :avatar => File.open("public/seeds/Bandida.png", "rb")
     },
     {
      :name => "Batera",
      :university => "Não definido",
      :avatar => File.open("public/seeds/Batera.png", "rb")
     },
     {
      :name => "Batorada",
      :university => "Não definido",
      :avatar => File.open("public/seeds/Batorada.png", "rb")
     },
     {
      :name => "Batuccão",
      :university => "Não definido",
      :avatar => File.open("public/seeds/Batuccão.png", "rb")
     },
     {
      :name => "Besouteria",
      :university => "Não definido",
      :avatar => File.open("public/seeds/Besouteria.png", "rb")
     },
     {
      :name => "Carniceiros",
      :university => "Não definido",
      :avatar => File.open("public/seeds/Carniceiros.png", "rb")
     },
     {
      :name => "Desestrutura",
      :university => "Não definido",
      :avatar => File.open("public/seeds/Desestrutura.png", "rb")
     },
     {
      :name => "Imperial",
      :university => "Não definido",
      :avatar => File.open("public/seeds/Imperial.png", "rb")
     },
     {
      :name => "Infanteria",
      :university => "Não definido",
      :avatar => File.open("public/seeds/Infanteria.png", "rb")
     },
     {
      :name => "Lobatucada",
      :university => "Não definido",
      :avatar => File.open("public/seeds/Lobatucada.png", "rb")
     },
     {
      :name => "Pirateria",
      :university => "Não definido",
      :avatar => File.open("public/seeds/Pirateria.png", "rb")
     },
     {
      :name => "Rateria",
      :university => "Não definido",
      :avatar => File.open("public/seeds/Rateria.png", "rb")
     },
     {
      :name => "Tatubola",
      :university => "Não definido",
      :avatar => File.open("public/seeds/Tatubola.png", "rb")
     },
     {
      :name => "Ufscar",
      :university => "Não definido",
      :avatar => File.open("public/seeds/Ufscar.png", "rb")
     },
     {
      :name => "Ziriguidum",
      :university => "Não definido",
      :avatar => File.open("public/seeds/Ziriguidum.png", "rb")
     },
     {
      :name => "Valorosa",
      :university => "Não definido",
      :avatar => File.open("public/seeds/Valorosa.png", "rb")
     },
     {
      :name => "Brejodum",
      :university => "Não definido",
      :avatar => File.open("public/seeds/Brejodum.png", "rb")
     },
     {
      :name => "Danada",
      :university => "Não definido",
      :avatar => File.open("public/seeds/Danada.png", "rb")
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
