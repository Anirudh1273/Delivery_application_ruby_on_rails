class ApiController < ApplicationController::API
    before_action :authenticate_token!

    private
    def authenticate_token!
        token = request.headers["Authorization"]&.split("")&.last
        @current_user = User.find_by(auth_token: token)
        render json: { error: "Unauthorized" }, status: :unauthorized unless @current_user
    end
end
