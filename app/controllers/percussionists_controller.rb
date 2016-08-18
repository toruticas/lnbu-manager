class PercussionistsController < ApplicationController
  before_action :authenticate_user!
  before_filter :init_percussionist

  before_action :require_user_authorization, :except => [:index, :show, :update, :list]
  before_action :require_analyst_authorization, :only => [:index, :show]

  def index
    @edition = Edition.last
    @percussionists = @participation.percussionists.order(:name)

    respond_to do |format|
      format.html { }
      format.json { render json: @percussionists }
      format.xml { render xml: @percussionists }
    end
  end

  def new
    if DateTime.now > Edition.last.limit_date
      redirect_to root_path
    else
      @percussionist = Percussionist.new
    end
  end

  def show
  	@percussionist = @participation.percussionists.friendly.find(params[:id])
  end

  def edit
  	@percussionist = @participation.percussionists.friendly.find(params[:id])
  end

  def create
    if DateTime.now > Edition.last.limit_date
      redirect_to root_path
    else
      @percussionist = @participation.percussionists.new(percussionist_params)

      if @percussionist.save
        flash[:notice] = "Ritmista adicionado com sucesso!"
        redirect_to participant_percussionists_path(@participant)
      else
        render 'new'
      end
    end
  end

  def update
    @percussionist = @participation.percussionists.friendly.find(params[:id])
    if current_user.participations.last == @participation
      @percussionist.regular = (params[:percussionist][:note].empty? ? 2 : 1)
      if @percussionist.update_attributes(percussionist_params)
        flash[:notice] = "Ritmista atualizado com sucesso!"
        redirect_to participant_percussionists_path(@participant)
      else
        render 'edit'
      end
    elsif current_user.is_moderator?
      if @percussionist.update_attributes(percussionist_moderator_params)
        flash[:notice] = "Ritmista atualizado com sucesso!"
        redirect_to participant_percussionists_path(@participant)
      else
        redirect_to [@participant, @percussionist]
      end
    else
      redirect_to root_path
    end
  end

  def destroy
    @percussionist = @participation.percussionists.friendly.find(params[:id])
    if @percussionist.destroy
      flash[:notice] = "Ritmista excluído com sucesso!"
      redirect_to participant_percussionists_path(@participant)
    else
      render 'edit'
    end
  end

  private
    def require_user_authorization
      if current_user.participations.last != @participation
        redirect_to root_path
      end
    end

    def require_analyst_authorization
      unless current_user.is_analyst? || current_user.participations.last == @participation
        redirect_to root_path
      end
    end

    def init_percussionist
      @participant = Participant.friendly.find(params[:participant_id])
      @participation = @participant.participations.last
    end

    def percussionist_params
      params.require(:percussionist).permit(:name, :nickname, :ra, :instrument,
        :enrollment_hash, :enrollment_photo, :document, :note, :gender, :course,
        :freshman)
    end

    def percussionist_moderator_params
      params.require(:percussionist).permit(:moderator_note, :regular, :present)
    end
end
