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

ActiveRecord::Schema[8.0].define(version: 2025_09_29_150654) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "companies", force: :cascade do |t|
    t.string "name", null: false
    t.string "website", null: false
    t.string "careers_url", null: false
    t.boolean "favourite", default: false
    t.datetime "last_checked_at"
    t.boolean "currently_hiring", default: false
    t.date "job_spotted_at"
    t.decimal "glassdoor_rating", precision: 2, scale: 1
    t.string "tech_stack"
    t.string "size"
    t.integer "remote", default: 0
    t.text "why_interested"
    t.text "general_notes"
    t.text "application_notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["favourite", "last_checked_at"], name: "index_companies_on_favourite_and_last_checked_at"
  end
end
