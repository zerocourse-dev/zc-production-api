require "rails_helper"

RSpec.describe "Api::V1::Books", type: :request do
  let(:user) { create(:user) }
  let(:token) { JsonWebToken.encode(user_id: user.id) }
  let(:auth_headers) { { "Authorization" => "Bearer #{token}" } }

  describe "GET /api/v1/books" do
    it "returns 401 without an Authorization header" do
      get "/api/v1/books"
      expect(response).to have_http_status(:unauthorized)
    end

    it "returns 200 with a valid token" do
      get "/api/v1/books", headers: auth_headers
      expect(response).to have_http_status(:ok)
    end

    it "returns the books in v1 envelope { data: [...], meta: { page, per_page, total } }" do
      create_list(:book, 3)
      get "/api/v1/books", headers: auth_headers
      json = JSON.parse(response.body)
      expect(json).to have_key("data")
      expect(json).to have_key("meta")
      expect(json["meta"].keys).to include("page", "per_page", "total")
      expect(json["data"].size).to eq(3)
    end

    it "paginates with page and per_page params" do
      create_list(:book, 25)
      get "/api/v1/books", params: { page: 2, per_page: 10 }, headers: auth_headers
      json = JSON.parse(response.body)
      expect(json["meta"]["page"]).to eq(2)
      expect(json["meta"]["per_page"]).to eq(10)
      expect(json["data"].size).to eq(10)
    end
  end

  describe "GET /api/v1/books/:id" do
    let(:book) { create(:book, title: "Found Me") }

    it "returns the book with 200" do
      get "/api/v1/books/#{book.id}", headers: auth_headers
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["data"]["title"]).to eq("Found Me")
    end

    it "returns 404 for missing book" do
      get "/api/v1/books/99999", headers: auth_headers
      expect(response).to have_http_status(:not_found)
    end
  end

  describe "POST /api/v1/books" do
    let(:author) { create(:author) }

    it "creates a book and returns 201" do
      post "/api/v1/books",
           params: { book: { title: "New", author_id: author.id, published_year: 2024 } },
           headers: auth_headers, as: :json
      expect(response).to have_http_status(:created)
      expect(JSON.parse(response.body)["data"]["title"]).to eq("New")
    end

    it "returns 422 on invalid params" do
      post "/api/v1/books",
           params: { book: { title: "", author_id: author.id } },
           headers: auth_headers, as: :json
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end
end
