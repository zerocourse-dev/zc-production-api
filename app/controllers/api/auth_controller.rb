# frozen_string_literal: true

# Api::AuthController — login + signup endpoints. Public (no JWT required).
#
# POST /api/auth/signup  — body: { email, password } -> 201, { token, user }
# POST /api/auth/login   — body: { email, password } -> 200, { token, user }
class Api::AuthController < ActionController::API
  def signup
    raise NotImplementedError, "Implement signup"
  end

  def login
    raise NotImplementedError, "Implement login"
  end
end
