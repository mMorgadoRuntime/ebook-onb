class EbooksController < ApplicationController
  before_action :find_ebook, only: [ :show, :download, :edit, :update ]
  before_action :require_login, except: [ :index, :show ]

  def index
    @ebooks = Ebook.includes(:tags)

    if params[:tags].present?
      @ebooks = @ebooks.tagged_with_any(params[:tags].split(",").map(&:strip))
    end

    if params[:author].present?
      @ebooks = @ebooks.with_author_any(params[:author].split(",").map(&:strip))
    end
  end

  def show
    @ebook.increment!(:page_views)
    @total_purchases = @ebook.purchases.count
  end

  def new
    @ebook = Ebook.new
  end

  def edit
  end

  def update
    ActiveRecord::Base.transaction do
      if @ebook.update(ebook_params)
        redirect_to @ebook, notice: "Ebook updated successfully."
      else
        flash.now[:alert] = "Failed to update ebook. Please check the errors."
        render :edit
      end
    end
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
    redirect_to @ebook.file_url, notice: "Ebook downloaded successfully.", allow_other_host: true
  end

  private

  def ebook_params
    params
      .require(:ebook)
      .permit(:title, :author, :price, :description, :file_url, :workflow_status, :cover, :tag_list)
      .merge(owner_id: current_user.id)
  end

  def find_ebook
    @ebook = Ebook.find(params[:id])
  end
end
