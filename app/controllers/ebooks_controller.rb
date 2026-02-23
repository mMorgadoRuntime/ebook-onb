class EbooksController < ApplicationController
  def index
    @ebooks = Ebook.all
  end

  def new
    @ebook = Ebook.new
  end

  def create
    @ebook = Ebook.new(ebook_params)
    if @ebook.save
      redirect_to root_path, notice: "Ebook created successfully."
    else
      flash.now[:alert] = "Failed to create ebook. Please check the errors."
      render :new
    end
  end

  private

  def ebook_params
    params.require(:ebook).permit(:title, :author, :price, :description, :file_url, :workflow_status).merge(owner_id: current_user.id)
  end
end
