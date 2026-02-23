class PurchasesController < ApplicationController
  def create
    ActiveRecord::Base.transaction do
      @purchase = Purchase.new(purchase_params)
      if @purchase.save
        redirect_to root_path, notice: "Purchase successful."
      else
        flash.now[:alert] = "Failed to complete purchase. Please check the errors."
        render :new
      end
    end
  end

  private

  def purchase_params
    params.require(:purchase).permit(:ebook_id).merge(user_id: current_user.id)
  end
end
