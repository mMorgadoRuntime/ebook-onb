class PurchasesController < ApplicationController
  before_action :require_login

  def create
    ActiveRecord::Base.transaction do
      @purchase = Purchase.new(purchase_params)
      if @purchase.save
        Notification.new(
          user_id: @purchase.ebook.owner_id,
          message: "Your ebook '#{@purchase.ebook.title}' was purchased by #{current_user.username}. Your ebook now has #{@purchase.ebook.purchases.count} purchases and #{@purchase.ebook.page_views} page views."
        ).save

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
