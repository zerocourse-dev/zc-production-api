# frozen_string_literal: true

# Api::V1::BooksController — REST CRUD for books.
#
# v1 uses offset-based pagination (page/per_page).
# Returns: { data: [book...], meta: { page, per_page, total } }
class Api::V1::BooksController < Api::BaseController
  def index
    raise NotImplementedError, "Implement index (offset pagination)"
  end

  def show
    raise NotImplementedError, "Implement show"
  end

  def create
    raise NotImplementedError, "Implement create"
  end
end
