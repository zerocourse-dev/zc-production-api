# frozen_string_literal: true

# Api::V2::BooksController — REST CRUD for books, v2.
#
# v2 uses cursor-based pagination (cursor/limit).
# Returns: { data: [book...], meta: { next_cursor: "...", has_more: true } }
#
# Why cursor over offset: stable across inserts, no expensive offset scans
# at large page numbers, the right primitive for infinite-scroll UIs.
class Api::V2::BooksController < Api::BaseController
  def index
    raise NotImplementedError, "Implement index (cursor pagination)"
  end

  def show
    raise NotImplementedError, "Implement show"
  end
end
