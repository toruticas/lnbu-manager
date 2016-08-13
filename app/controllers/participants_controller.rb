class ParticipantsController < ApplicationController
  before_action :authenticate_user!, except: [:statistics]

  def index
    @participantions = Edition.last.participations.order(:name)
  end

  def show
    @participant = Participant.friendly.find(params[:id])
    @participation = @participant.participations.last
    @edition = Edition.last
    if @participation.edition != @edition
      @participation = nil
    else
      if @participation.user
        @user_email = @participation.user.email
      else
        @user_email = "Nenhum usuário foi vinculada a essa participação."
      end
    end
  end

  def edit
    @participant = Participant.friendly.find(params[:id])
    if current_user.last_participation != @participant
      redirect_to root_path
    end
  end

  def update
    @participant = Participant.friendly.find(params[:id])
    if current_user.last_participation != @participant
      redirect_to root_path
    else
      if @participant.update_attributes(participant_params)
        flash[:notice] = "Bateria atualizada com sucesso."
        redirect_to edit_participant_path(@participant)
      else
        render 'edit'
      end
    end
  end

  def statistics
    if params[:id] == "all"
      @percussionists = Percussionist.all
    else
      @participant = Participant.friendly.find(params[:id])
      @participation = @participant.participations.last
      @percussionists = @participation.percussionists
    end

    percussionists = @percussionists
    ritmistas = {
      total: percussionists.size,
      instrumentos: {
        surdos: percussionists.where("instrument LIKE '%SURDO%' OR
          instrument LIKE '%REBOLO%'").size,
        caixas: percussionists.where("instrument LIKE '%caixa%'").size,
        tamborins: percussionists.where("instrument LIKE '%tamborim%' OR
          instrument LIKE '%tamborin%'").size,
        repeniques: percussionists.where("instrument LIKE '%ripinique%' OR
          instrument LIKE '%repinique%' OR instrument LIKE '%repenique%' OR
          instrument LIKE '%ripa%' OR instrument LIKE '%repique%'").size,
        agogos: percussionists.where("instrument LIKE '%agogô%' OR
          instrument LIKE '%agogo%'").size,
        chocalhos: percussionists.where("instrument LIKE '%ganzá%' OR
          instrument LIKE '%ganza%' OR instrument LIKE '%rocar%' OR
          instrument LIKE '%chocalho%'").size,
        cuicas: percussionists.where("instrument LIKE '%cuica%'").size,
        mestres: percussionists.where("instrument LIKE '%mestre%' OR
          instrument LIKE '%mestra%'").size,
        indefinidos: percussionists.where(instrument: "").size
      }
    }

    percussionists = @percussionists.where(gender: true)
    mulheres = {
      total: percussionists.size,
      instrumentos: {
        surdos: percussionists.where("instrument LIKE '%SURDO%' OR
          instrument LIKE '%REBOLO%'").size,
        caixas: percussionists.where("instrument LIKE '%caixa%'").size,
        tamborins: percussionists.where("instrument LIKE '%tamborim%' OR
          instrument LIKE '%tamborin%'").size,
        repeniques: percussionists.where("instrument LIKE '%ripinique%' OR
          instrument LIKE '%repinique%' OR instrument LIKE '%repenique%' OR
          instrument LIKE '%ripa%' OR instrument LIKE '%repique%'").size,
        agogos: percussionists.where("instrument LIKE '%agogô%' OR
          instrument LIKE '%agogo%'").size,
        chocalhos: percussionists.where("instrument LIKE '%ganzá%' OR
          instrument LIKE '%ganza%' OR instrument LIKE '%rocar%' OR
          instrument LIKE '%chocalho%'").size,
        cuicas: percussionists.where("instrument LIKE '%cuica%'").size,
        mestres: percussionists.where("instrument LIKE '%mestre%' OR
          instrument LIKE '%mestra%'").size,
        indefinidos: percussionists.where(instrument: "").size
      }
    }

    percussionists = @percussionists.where(gender: false)
    homens = {
      total: percussionists.size,
      instrumentos: {
        surdos: percussionists.where("instrument LIKE '%SURDO%' OR
          instrument LIKE '%REBOLO%'").size,
        caixas: percussionists.where("instrument LIKE '%caixa%'").size,
        tamborins: percussionists.where("instrument LIKE '%tamborim%' OR
          instrument LIKE '%tamborin%'").size,
        repeniques: percussionists.where("instrument LIKE '%ripinique%' OR
          instrument LIKE '%repinique%' OR instrument LIKE '%repenique%' OR
          instrument LIKE '%ripa%' OR instrument LIKE '%repique%'").size,
        agogos: percussionists.where("instrument LIKE '%agogô%' OR
          instrument LIKE '%agogo%'").size,
        chocalhos: percussionists.where("instrument LIKE '%ganzá%' OR
          instrument LIKE '%ganza%' OR instrument LIKE '%rocar%' OR
          instrument LIKE '%chocalho%'").size,
        cuicas: percussionists.where("instrument LIKE '%cuica%'").size,
        mestres: percussionists.where("instrument LIKE '%mestre%' OR
          instrument LIKE '%mestra%'").size,
        indefinidos: percussionists.where(instrument: "").size
      }
    }

    percussionists = @percussionists.where(freshman: false)
    veteranos = {
      total: percussionists.size,
      homens: percussionists.where(gender: false).size,
      mulheres: percussionists.where(gender: true).size,
      instrumentos: {
        surdos: percussionists.where("instrument LIKE '%SURDO%' OR
          instrument LIKE '%REBOLO%'").size,
        caixas: percussionists.where("instrument LIKE '%caixa%'").size,
        tamborins: percussionists.where("instrument LIKE '%tamborim%' OR
          instrument LIKE '%tamborin%'").size,
        repeniques: percussionists.where("instrument LIKE '%ripinique%' OR
          instrument LIKE '%repinique%' OR instrument LIKE '%repenique%' OR
          instrument LIKE '%ripa%' OR instrument LIKE '%repique%'").size,
        agogos: percussionists.where("instrument LIKE '%agogô%' OR
          instrument LIKE '%agogo%'").size,
        chocalhos: percussionists.where("instrument LIKE '%ganzá%' OR
          instrument LIKE '%ganza%' OR instrument LIKE '%rocar%' OR
          instrument LIKE '%chocalho%'").size,
        cuicas: percussionists.where("instrument LIKE '%cuica%'").size,
        mestres: percussionists.where("instrument LIKE '%mestre%' OR
          instrument LIKE '%mestra%'").size,
        indefinidos: percussionists.where(instrument: "").size
      }
    }

    percussionists = @percussionists.where(freshman: true)
    bixos = {
      total: percussionists.size,
      homens: percussionists.where(gender: false).size,
      mulheres: percussionists.where(gender: true).size,
      instrumentos: {
        surdos: percussionists.where("instrument LIKE '%SURDO%' OR
          instrument LIKE '%REBOLO%'").size,
        caixas: percussionists.where("instrument LIKE '%caixa%'").size,
        tamborins: percussionists.where("instrument LIKE '%tamborim%' OR
          instrument LIKE '%tamborin%'").size,
        repeniques: percussionists.where("instrument LIKE '%ripinique%' OR
          instrument LIKE '%repinique%' OR instrument LIKE '%repenique%' OR
          instrument LIKE '%ripa%' OR instrument LIKE '%repique%'").size,
        agogos: percussionists.where("instrument LIKE '%agogô%' OR
          instrument LIKE '%agogo%'").size,
        chocalhos: percussionists.where("instrument LIKE '%ganzá%' OR
          instrument LIKE '%ganza%' OR instrument LIKE '%rocar%' OR
          instrument LIKE '%chocalho%'").size,
        cuicas: percussionists.where("instrument LIKE '%cuica%'").size,
        mestres: percussionists.where("instrument LIKE '%mestre%' OR
          instrument LIKE '%mestra%'").size,
        indefinidos: percussionists.where(instrument: "").size
      }
    }

    @statistics = {
      ritmistas: ritmistas,
      mulheres: mulheres,
      homens: homens,
      veteranos: veteranos,
      bixos: bixos
    }

    # aux = 0
    # @statistics[:ritmistas][:instrumentos].each { |key, value| aux += value }
    # @statistics[:ritmistas][:instrumentos][:desvio] =
    #   (aux-ritmistas[:total] > 0 ? aux-ritmistas[:total]*3 : 0)

    # aux = 0
    # @statistics[:mulheres][:instrumentos].each { |key, value| aux += value }
    # @statistics[:mulheres][:instrumentos][:desvio] =
    #   (aux-mulheres[:total] < 0 ? aux-mulheres[:total] : 0)

    # aux = 0
    # @statistics[:homens][:instrumentos].each { |key, value| aux += value }
    # @statistics[:homens][:instrumentos][:desvio] =
    #   (aux-homens[:total]<0 ? aux-homens[:total] : 0)

    # aux = 0
    # @statistics[:bixos][:instrumentos].each { |key, value| aux += value }
    # @statistics[:bixos][:instrumentos][:desvio] =
    #   (aux-bixos[:total]<0 ? aux-bixos[:total] : 0)

    # aux = 0
    # @statistics[:veteranos][:instrumentos].each { |key, value| aux += value }
    # @statistics[:veteranos][:instrumentos][:desvio] =
    #   (aux-veteranos[:total]<0 ? aux-veteranos[:total] : 0)
    if params[:id] == "all"
      @statistics[:maximos] = {}
      @statistics[:minimos] = {}
      @statistics[:maximos_per] = {}
      @statistics[:minimos_per] = {}
      max_t ||= 0
      max_m ||= 0
      max_f ||= 0
      max_b ||= 0
      max_v ||= 0
      max_m_per ||= 0.0
      max_f_per ||= 0.0
      max_b_per ||= 0.0
      max_v_per ||= 0.0
      min_m_per ||= 99999.9
      min_f_per ||= 99999.9
      min_b_per ||= 99999.9
      min_v_per ||= 99999.9
      min_t ||= 99999
      min_m ||= 99999
      min_f ||= 99999
      min_b ||= 99999
      min_v ||= 99999
      Participant.all.each do |p|
        next if p.name == "Tubatuque" || p.name == "Valorosa"
        aux_t = p.participations.last.percussionists.size
        aux_m = p.participations.last.percussionists.where(gender: false).size
        aux_f = p.participations.last.percussionists.where(gender: true).size
        aux_b = p.participations.last.percussionists.where(freshman: true).size
        aux_v = p.participations.last.percussionists.where(freshman: false).size
        @statistics[:maximos][:total] ||= p.name
        @statistics[:maximos][:homens] ||= p.name
        @statistics[:maximos][:mulheres] ||= p.name
        @statistics[:maximos][:bixos] ||= p.name
        @statistics[:maximos][:veteranos] ||= p.name
        @statistics[:minimos][:total] ||= p.name
        @statistics[:minimos][:homens] ||= p.name
        @statistics[:minimos][:mulheres] ||= p.name
        @statistics[:minimos][:bixos] ||= p.name
        @statistics[:minimos][:veteranos] ||= p.name
        ## Máximos Absolutos
        if aux_t > max_t
          @statistics[:maximos][:total] = "#{p.name} com #{aux_t} ritmistas"
          max_t = aux_t
        end
        if aux_m > max_m
          @statistics[:maximos][:homens] = "#{p.name} com #{aux_m} homens"
          max_m = aux_m
        end
        if aux_f > max_f
          @statistics[:maximos][:mulheres] = "#{p.name} com #{aux_f} mulheres"
          max_f = aux_f
        end
        if aux_b > max_b
          @statistics[:maximos][:bixos] = "#{p.name} com #{aux_b} bixos"
          max_b = aux_b
        end
        if aux_v > max_v
          @statistics[:maximos][:veteranos] = "#{p.name} com #{aux_v} veteranos"
          max_v = aux_v
        end
        ## Mínimos Absolutos
        if aux_t < min_t
          @statistics[:minimos][:total] = "#{p.name} com #{aux_t} ritmistas"
          min_t = aux_t
        end
        if aux_m < min_m
          @statistics[:minimos][:homens] = "#{p.name} com #{aux_m} homens"
          min_m = aux_m
        end
        if aux_f < min_f
          @statistics[:minimos][:mulheres] = "#{p.name} com #{aux_f} mulheres"
          min_f = aux_f
        end
        if aux_b < min_b
          @statistics[:minimos][:bixos] = "#{p.name} com #{aux_b} bixos"
          min_b = aux_b
        end
        if aux_v < min_v
          @statistics[:minimos][:veteranos] = "#{p.name} com #{aux_v} veteranos"
          min_v = aux_v
        end
        ## Máximos em Porcentagem
        if aux_m.to_f/aux_t > max_m_per
          max_m_per = aux_m.to_f/aux_t
          @statistics[:maximos_per][:homens] =
            "#{p.name} com #{max_m_per.round(4)*100}% homens"
        end
        if aux_f.to_f/aux_t > max_f_per
          max_f_per = aux_f.to_f/aux_t
          @statistics[:maximos_per][:mulheres] =
            "#{p.name} com #{max_f_per.round(4)*100}% mulheres"
        end
        if aux_b.to_f/aux_t > max_b_per
          max_b_per = aux_b.to_f/aux_t
          @statistics[:maximos_per][:bixos] =
            "#{p.name} com #{max_b_per.round(4)*100}% bixos"
        end
        if aux_v.to_f/aux_t > max_v_per
          max_v_per = aux_v.to_f/aux_t
          @statistics[:maximos_per][:veteranos] =
            "#{p.name} com #{max_v_per.round(4)*100}% veteranos"
        end
        ## Mínimos em porcentagem
        if aux_m.to_f/aux_t < min_m_per
          min_m_per = aux_m.to_f/aux_t
          @statistics[:minimos_per][:homens] =
            "#{p.name} com #{min_m_per.round(4)*100}% homens"
        end
        if aux_f.to_f/aux_t < min_f_per
          min_f_per = aux_f.to_f/aux_t
          @statistics[:minimos_per][:mulheres] =
            "#{p.name} com #{min_f_per.round(4)*100}% mulheres"
        end
        if aux_b.to_f/aux_t < min_b_per
          min_b_per = aux_b.to_f/aux_t
          @statistics[:minimos_per][:bixos] =
            "#{p.name} com #{min_b_per.round(4)*100}% bixos"
        end
        if aux_v.to_f/aux_t < min_v_per
          min_v_per = aux_v.to_f/aux_t
          @statistics[:minimos_per][:veteranos] =
            "#{p.name} com #{min_v_per.round(4)*100}% veteranos"
        end
      end
    end

    respond_to do |format|
      format.html {
        @baterias = Participant.order(:name).all.map{ |p| [p.id, p.name]}

        aux = ritmistas[:instrumentos].map do |k, v|
          [k.to_s.titleize,v] if k!=:total
        end

        @chart_all = pie_chart("Distribuição dos Instrumentos", aux)

        instrumentos = ritmistas[:instrumentos].map{ |k, v|
          k.to_s.titleize if k != :total
        }
        homens = homens[:instrumentos].map{ |k, v| v if k != :total}
        mulheres = mulheres[:instrumentos].map{ |k, v| v if k != :total}

        @chart_gender = LazyHighCharts::HighChart.new('graph') do |f|
          f.title(:text => "Distribuição dos Instrumentos Por Gênero")
          f.xAxis(:categories => instrumentos)
          puts "\n\n\n\n\n\n\n#{homens}\n\n\n\n\n"
          f.series(:name => "Homens", :yAxis => 0, :data => homens)
          f.series(:name => "Mulheres", :yAxis => 0, :data => mulheres)

          f.yAxis [
            {:title => {:text => "Número de Ritmistas", :margin => 70} },
          ]

          f.legend(align: 'right', verticalAlign: 'top', y: 75, x: -50,
                   layout: 'vertical',)
          f.chart({defaultSeriesType: "column"})
          f.series(type: 'pie', name: 'Total de ritmistas',
                   data: [
                     {name: 'Homens', y: @statistics[:homens][:total]},
                     {name: 'Mulheres', y: @statistics[:mulheres][:total]}
                   ],
                   center: [700, 50], size: 100, showInLegend: false)
        end

        bixos = @statistics[:bixos][:instrumentos].map{ |k, v|
          v if k != :total
        }
        veteranos = @statistics[:veteranos][:instrumentos].map{ |k, v|
          v if k != :total
        }

        @chart_freshman = LazyHighCharts::HighChart.new('graph') do |f|
          f.title(:text => "Distribuição dos Instrumentos Por Gênero")
          f.xAxis(:categories => instrumentos)
          puts "\n\n\n\n\n\n\n#{homens}\n\n\n\n\n"
          f.series(:name => "Veteranos", :yAxis => 0, :data => veteranos)
          f.series(:name => "Bixos", :yAxis => 0, :data => bixos)

          f.yAxis [
            {:title => {:text => "Número de Ritmistas", :margin => 70} },
          ]

          f.legend(align: 'right', verticalAlign: 'top', y: 75, x: -50,
                   layout: 'vertical',)
          f.chart({defaultSeriesType: "column"})
          f.series(type: 'pie', name: 'Total de ritmistas',
                   data: [
                     {name: 'Veteranos', y: @statistics[:veteranos][:total]},
                     {name: 'Bixos', y: @statistics[:bixos][:total]}
                   ],
                   center: [700, 50], size: 100, showInLegend: false)
        end
      }
      format.json {
        render :json => @statistics
      }
      format.xml {
        render :xml => @statistics
      }
    end

    # @chart_instrument_freshman = LazyHighCharts::HighChart.new('graph') do |f|
    #   f.title(:text => "Distribuição dos Instrumentos Por Ingresso")
    #   f.xAxis(:categories => instrumentos)
    #   f.series(:name => "Homens", :yAxis => 0, :data => homens)
    #   f.series(:name => "Mulheres", :yAxis => 0, :data => mulheres)

    #   f.yAxis [
    #     {:title => {:text => "Número de Ritmistas", :margin => 70} },
    #   ]

    #   f.legend(:align => 'right', :verticalAlign => 'top', :y => 75, :x => -50, :layout => 'vertical',)
    #   f.chart({:defaultSeriesType=>"column"})
    #   f.series(:type=> 'pie',:name=> 'Total de ritmistas',
    #            :data=> [
    #              {:name=> 'Bixos/Calouros', :y=> @ritmistas[:bixos]},
    #              {:name=> 'Veteranos', :y=> @ritmistas[:veterano]}
    #            ],
    #            :center=> [750, 50], :size=> 100, :showInLegend=> false)
    # end
  end

  def pie_chart(title, values)
    return LazyHighCharts::HighChart.new('pie') do |f|
      f.chart({:defaultSeriesType=>"pie" , :margin=> [50, 200, 60, 170]} )
      series = {
        :type=> 'pie',
        :name=> 'Browser share',
        :data=> values
      }
      f.series(series)
      f.options[:title][:text] = title
      f.legend(:layout=> 'vertical',:style=> {
                 :left=> 'auto',
                 :bottom=> 'auto',
                 :right=> '50px',
                 :top=> '100px'
      })
      f.plot_options(:pie=>{
                       :allowPointSelect=>true,
                       :cursor=>"pointer" ,
                       :dataLabels=>{
                         :enabled=>true,
                         :color=>"black",
                         :style=>{
                           :font=>"13px Trebuchet MS, Verdana, sans-serif"
                         }
                       }
      })
    end
  end

  private
  def participant_params
    params.require(:participant).permit(:name, :university, :contact,
                                        :description, :avatar)
  end
end
