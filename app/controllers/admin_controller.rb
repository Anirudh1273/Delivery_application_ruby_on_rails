class AdminController < ApplicationController
    before_action :authenticate_user!
    before_action :ensure_admin!

    def dashboard
        @orders = Order.all
        @users = User.all
    end

    private

    def ensure_admin!
        unless current_user.admin?
            redirect_to root_path, alert: "Access Denied: Admins only."
        end
    end
end
