require "rails_helper"

RSpec.describe "Api::Auth", type: :request do
  describe "POST /api/auth/signup" do
    it "creates a new user and returns a JWT" do
      post "/api/auth/signup", params: { email: "new@example.com", password: "secret123" }, as: :json
      expect(response).to have_http_status(:created)
      json = JSON.parse(response.body)
      expect(json).to have_key("token")
      expect(json["user"]["email"]).to eq("new@example.com")
    end

    it "returns 422 on invalid email" do
      post "/api/auth/signup", params: { email: "not-an-email", password: "secret123" }, as: :json
      expect(response).to have_http_status(:unprocessable_entity)
    end

    it "returns 422 on duplicate email" do
      User.create!(email: "taken@example.com", password: "secret123")
      post "/api/auth/signup", params: { email: "taken@example.com", password: "secret123" }, as: :json
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  describe "POST /api/auth/login" do
    let!(:user) { User.create!(email: "u@example.com", password: "secret123") }

    it "returns a JWT on correct credentials" do
      post "/api/auth/login", params: { email: "u@example.com", password: "secret123" }, as: :json
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)).to have_key("token")
    end

    it "returns 401 on wrong password" do
      post "/api/auth/login", params: { email: "u@example.com", password: "wrong" }, as: :json
      expect(response).to have_http_status(:unauthorized)
    end

    it "returns 401 on unknown email" do
      post "/api/auth/login", params: { email: "nobody@example.com", password: "secret123" }, as: :json
      expect(response).to have_http_status(:unauthorized)
    end
  end
end
