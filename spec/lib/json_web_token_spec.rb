require "rails_helper"

RSpec.describe JsonWebToken do
  describe ".encode and .decode round-trip" do
    it "decodes what was encoded" do
      token = described_class.encode(user_id: 42)
      payload = described_class.decode(token)
      expect(payload["user_id"]).to eq(42)
    end

    it "produces a non-empty string" do
      token = described_class.encode(user_id: 1)
      expect(token).to be_a(String)
      expect(token).not_to be_empty
    end
  end

  describe ".decode error handling" do
    it "raises on garbage tokens" do
      expect { described_class.decode("not.a.real.jwt") }.to raise_error(JWT::DecodeError)
    end

    it "raises on tokens signed with the wrong key" do
      bad = JWT.encode({ user_id: 1, exp: 1.hour.from_now.to_i }, "wrong-secret", "HS256")
      expect { described_class.decode(bad) }.to raise_error(JWT::DecodeError)
    end
  end

  describe "expiration" do
    it "raises on expired tokens" do
      expired_token = described_class.encode({ user_id: 1 }, exp: 1.hour.ago)
      expect { described_class.decode(expired_token) }.to raise_error(JWT::DecodeError)
    end
  end
end
