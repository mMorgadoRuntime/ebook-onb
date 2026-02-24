# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_02_24_142828) do
  create_table "ebooks", force: :cascade do |t|
    t.string "author"
    t.datetime "created_at", null: false
    t.text "description"
    t.integer "download_count", default: 0
    t.string "file_url"
    t.integer "owner_id", null: false
    t.integer "page_views", default: 0
    t.decimal "price", precision: 10, scale: 2
    t.string "title"
    t.datetime "updated_at", null: false
    t.string "workflow_status", default: "draft"
    t.index ["owner_id"], name: "index_ebooks_on_owner_id"
  end

  create_table "notifications", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "message"
    t.datetime "updated_at", null: false
    t.integer "user_id"
  end

  create_table "purchases", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "ebook_id", null: false
    t.decimal "price", precision: 10, scale: 2
    t.string "status", default: "pending"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["ebook_id"], name: "index_purchases_on_ebook_id"
    t.index ["user_id"], name: "index_purchases_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.boolean "enabled", default: true
    t.string "password_digest"
    t.datetime "password_updated_at"
    t.string "role"
    t.datetime "updated_at", null: false
    t.string "username"
  end

  add_foreign_key "ebooks", "users", column: "owner_id"
  add_foreign_key "purchases", "ebooks"
  add_foreign_key "purchases", "users"
end
