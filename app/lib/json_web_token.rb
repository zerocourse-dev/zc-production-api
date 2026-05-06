# frozen_string_literal: true

# JsonWebToken — encode/decode JWT tokens for authentication.
#
# This is a deliberately tiny helper. In a real app, tokens have:
#   - Expiration (exp claim)
#   - Issuer (iss claim)
#   - Refresh tokens or rotation
#   - Better secret management (Rails credentials, not ENV)
#
# Implement:
#   - encode(payload, exp: 24.hours.from_now) — returns a JWT string.
#     Must accept BOTH `encode(user_id: 42)` AND `encode({user_id: 42}, exp: ...)`.
#   - decode(token) — returns the decoded payload as HashWithIndifferentAccess,
#     or raises JWT::DecodeError on invalid/expired tokens
class JsonWebToken
  SECRET_KEY = ENV.fetch("JWT_SECRET", "dev-only-secret-please-set-JWT_SECRET-in-production").freeze

  def self.encode(payload = nil, exp: 24.hours.from_now, **kwargs)
    raise NotImplementedError, "Implement JsonWebToken.encode"
  end

  def self.decode(token)
    raise NotImplementedError, "Implement JsonWebToken.decode"
  end
end
