# Production API — Books & Authors

A ZeroCourse project for the **Ruby on Rails Mastery** path, Module 5: API Design & Architecture.

Build a production-quality REST API for a Books & Authors domain. The skeleton gives you a working Rails 8.1 API-only app with the routes, models, factories, and request specs. You implement the controllers and JWT helper to make the tests pass.

This template covers the **REST core**: JWT auth, v1/v2 versioning, pagination strategies (offset and cursor), error handling, request specs. The original checkpoint also asks for **GraphQL alongside REST**, **OpenAPI documentation**, and **rate limiting via Rack::Attack** — those are stretch goals you add on top of this skeleton (see "Stretch goals" below).

## What's in the skeleton

```
app/
├── controllers/api/
│   ├── base_controller.rb       (skeleton — implement JWT auth + error rescues)
│   ├── auth_controller.rb       (skeleton — signup, login)
│   ├── v1/books_controller.rb   (skeleton — offset pagination)
│   └── v2/books_controller.rb   (skeleton — cursor pagination)
├── lib/
│   └── json_web_token.rb        (skeleton — encode/decode)
└── models/                      (User, Author, Book — fully implemented)

spec/
├── lib/json_web_token_spec.rb           (encode/decode round-trip, expiration, errors)
├── requests/api/auth_spec.rb            (signup/login, 422/401 cases)
├── requests/api/v1/books_spec.rb        (auth gating, offset pagination, CRUD)
└── requests/api/v2/books_spec.rb        (cursor pagination, has_more)
```

24 request/lib specs covering the contract. CI runs them on every push.

## Getting Started

1. `bundle install`
2. `bundle exec rails db:create db:migrate`
3. `bundle exec rspec` — all tests fail with `NotImplementedError`
4. Implement in this order:
   1. `app/lib/json_web_token.rb` (used by everything else)
   2. `app/controllers/api/base_controller.rb` (auth + rescues)
   3. `app/controllers/api/auth_controller.rb` (signup, login)
   4. `app/controllers/api/v1/books_controller.rb` (offset pagination)
   5. `app/controllers/api/v2/books_controller.rb` (cursor pagination)

## Tips

- **`User` model uses `has_secure_password`.** Bcrypt is in the Gemfile. The `password_digest` column is already there.
- **`JsonWebToken.encode` must accept both forms.** The tests call it as `encode(user_id: 42)` (kwargs) AND as `encode({user_id: 1}, exp: 1.hour.ago)` (explicit hash + exp). Use a flexible signature.
- **For v1 offset pagination,** apply `per_page` and `(page - 1) * per_page` to `Book.order(:id)`. Total count goes in meta.
- **For v2 cursor pagination,** the cursor is just an id. Fetch `Book.where("id > ?", cursor).order(:id).limit(N + 1)` — if you got N+1 results, set `has_more: true` and use the Nth row's id as `next_cursor`.
- **Authorization header format:** `Bearer <token>`. Split on space, take last.
- **Error responses:** `rescue_from ActiveRecord::RecordNotFound`, `JWT::DecodeError`, and `ActiveRecord::RecordInvalid` in BaseController.

## Stretch goals (not in the skeleton; build them yourself)

The original curriculum brief asks for these. Add them to your fork:

- **GraphQL endpoint** — `gem "graphql"`, `gem "graphiql-rails"`. Mount at `/graphql`. Same domain, different shape.
- **OpenAPI / Swagger** — `gem "rswag"` generates Swagger docs from your request specs.
- **Rate limiting** — `gem "rack-attack"` (already in Gemfile). Throttle by IP, throttle login attempts, throttle authenticated requests at a higher rate.
- **API versioning header strategy** — accept `Api-Version: v2` header in addition to URL versioning.
- **Cursor encoding** — base64-encode cursors so they're opaque.

The grader (or you, reviewing your own work) checks: do the stretch goals work end-to-end? Do they have tests? Are they wired into the existing app cleanly?

## Running Tests

```bash
bundle exec rspec                                # All tests
bundle exec rspec spec/lib/                      # Just JWT helper
bundle exec rspec spec/requests/api/auth_spec.rb # Just auth flow
bundle exec rspec spec/requests/api/v1/          # Just v1
```

## Submission

Push to your fork. CI runs the test suite. When the 24 base tests are green AND you've added at least 2 of the stretch goals (with tests), you're done.
