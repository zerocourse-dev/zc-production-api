# frozen_string_literal: true

# Api::BaseController — shared base for all API controllers (v1 and v2).
#
# Should provide:
#   - JWT authentication (sets @current_user)
#   - Consistent JSON error responses for unauthorized / not_found / unprocessable
#
# Implement:
#   - before_action :authenticate_request!
#   - private #authenticate_request! — extract Authorization header, decode, set @current_user
#   - rescue_from ActiveRecord::RecordNotFound — render { error: "Not found" }, status: :not_found
#   - rescue_from JWT::DecodeError — render { error: "Invalid token" }, status: :unauthorized
class Api::BaseController < ActionController::API
  # TODO: before_action :authenticate_request!
  # TODO: rescue_from blocks for RecordNotFound, JWT::DecodeError, ActiveRecord::RecordInvalid

  private

  def authenticate_request!
    raise NotImplementedError, "Implement authenticate_request!"
  end

  attr_reader :current_user
end
