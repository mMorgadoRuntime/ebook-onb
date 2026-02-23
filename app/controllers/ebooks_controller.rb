class EbooksController < ApplicationController
  before_action :find_ebook, only: [ :show, :download ]

  def index
    @ebooks = Ebook.all
  end

  def show
    @ebook.increment!(:page_views)
  end

  def new
    @ebook = Ebook.new
  end

  def create
    ActiveRecord::Base.transaction do
      @ebook = Ebook.new(ebook_params)
      if @ebook.save
        @ebook.owner.role = "seller"
        @ebook.owner.save
        redirect_to root_path, notice: "Ebook created successfully."
      else
        flash.now[:alert] = "Failed to create ebook. Please check the errors."
        render :new
      end
    end
  end

  def download
    if not @ebook.file_url
      render json: {
        error: "Ebook file not found."
      }, status: :not_found
      return
    end

    @ebook.increment!(:download_count)
    redirect_to @ebook.file_url, notice: "Ebook downloaded successfully."
  end

  private

  def ebook_params
    params
      .require(:ebook)
      .permit(:title, :author, :price, :description, :file_url, :workflow_status)
      .merge(owner_id: current_user.id)
  end

  def find_ebook
    @ebook = Ebook.find(params[:id])
  end
end
