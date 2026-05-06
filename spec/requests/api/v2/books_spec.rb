require "rails_helper"

RSpec.describe "Api::V2::Books", type: :request do
  let(:user) { create(:user) }
  let(:token) { JsonWebToken.encode(user_id: user.id) }
  let(:auth_headers) { { "Authorization" => "Bearer #{token}" } }

  describe "GET /api/v2/books" do
    it "returns the books in v2 envelope { data: [...], meta: { next_cursor, has_more } }" do
      create_list(:book, 3)
      get "/api/v2/books", headers: auth_headers
      json = JSON.parse(response.body)
      expect(json).to have_key("data")
      expect(json["meta"].keys).to include("next_cursor", "has_more")
    end

    it "limits results via the limit param" do
      create_list(:book, 5)
      get "/api/v2/books", params: { limit: 2 }, headers: auth_headers
      json = JSON.parse(response.body)
      expect(json["data"].size).to eq(2)
      expect(json["meta"]["has_more"]).to be true
    end

    it "uses cursor to fetch next page" do
      books = create_list(:book, 5)
      get "/api/v2/books", params: { limit: 2 }, headers: auth_headers
      first_page = JSON.parse(response.body)
      cursor = first_page["meta"]["next_cursor"]
      expect(cursor).to be_present

      get "/api/v2/books", params: { limit: 2, cursor: cursor }, headers: auth_headers
      second_page = JSON.parse(response.body)
      expect(second_page["data"].size).to eq(2)

      first_ids = first_page["data"].map { |b| b["id"] }
      second_ids = second_page["data"].map { |b| b["id"] }
      expect(first_ids & second_ids).to be_empty # no overlap
    end

    it "sets has_more: false on the last page" do
      create_list(:book, 3)
      get "/api/v2/books", params: { limit: 100 }, headers: auth_headers
      expect(JSON.parse(response.body)["meta"]["has_more"]).to be false
    end
  end

  describe "GET /api/v2/books/:id" do
    it "returns 404 for missing book" do
      get "/api/v2/books/99999", headers: auth_headers
      expect(response).to have_http_status(:not_found)
    end
  end
end
