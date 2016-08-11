class PagesController < ApplicationController
  def index
    if user_signed_in?
      @notices = current_user.notices.where(:read=>false)
      if @notices.empty?
        @notices = nil
      end
    end
  end

  def create_notice
    @notice = Notice.new(notice_params)

    unless @notice.valid?
      @organizers = Edition.last.organizers.order(:priority)
      render 'contact'
    else
      User.where("role <= 1").each do |user|
        params[:notice][:user] = user.id
        user.notices.create(notice_params)
      end
      redirect_to root_path
    end
  end

  def privacy
  end

  def notice
    if user_signed_in?
      current_user.notices.where(:read=>false).each do |notification|
        notification.read = true
        notification.save
        puts "\n\n\n\n\n\n\n\nOIII\n\n\n\n\n\n\n\n"
      end
    end
    redirect_to root_path
  end

  private
    def notice_params
      params.require(:notice).permit(:from, :email, :notification)
    end
end
