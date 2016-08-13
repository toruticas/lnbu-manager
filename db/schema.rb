# encoding: UTF-8
# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# Note that this schema.rb definition is the authoritative source for your
# database schema. If you need to create the application database on another
# system, you should be using db:schema:load, not running all the migrations
# from scratch. The latter is a flawed and unsustainable approach (the more migrations
# you'll amass, the slower it'll run and the greater likelihood for issues).
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema.define(version: 20160813024724) do

  create_table "editions", force: :cascade do |t|
    t.string   "title",               limit: 255
    t.integer  "year",                limit: 4
    t.string   "abstract",            limit: 255
    t.text     "description",         limit: 65535
    t.datetime "limit_date"
    t.boolean  "finished",            limit: 1
    t.string   "banner_file_name",    limit: 255
    t.string   "banner_content_type", limit: 255
    t.integer  "banner_file_size",    limit: 4
    t.datetime "banner_updated_at"
    t.datetime "created_at",                        null: false
    t.datetime "updated_at",                        null: false
  end

  create_table "friendly_id_slugs", force: :cascade do |t|
    t.string   "slug",           limit: 255, null: false
    t.integer  "sluggable_id",   limit: 4,   null: false
    t.string   "sluggable_type", limit: 50
    t.string   "scope",          limit: 255
    t.datetime "created_at"
  end

  add_index "friendly_id_slugs", ["slug", "sluggable_type", "scope"], name: "index_friendly_id_slugs_on_slug_and_sluggable_type_and_scope", unique: true, using: :btree
  add_index "friendly_id_slugs", ["slug", "sluggable_type"], name: "index_friendly_id_slugs_on_slug_and_sluggable_type", using: :btree
  add_index "friendly_id_slugs", ["sluggable_id"], name: "index_friendly_id_slugs_on_sluggable_id", using: :btree
  add_index "friendly_id_slugs", ["sluggable_type"], name: "index_friendly_id_slugs_on_sluggable_type", using: :btree

  create_table "notices", force: :cascade do |t|
    t.text     "notification", limit: 65535
    t.string   "from",         limit: 255
    t.string   "email",        limit: 255
    t.integer  "user_id",      limit: 4
    t.boolean  "read",         limit: 1
    t.datetime "created_at",                 null: false
    t.datetime "updated_at",                 null: false
  end

  add_index "notices", ["user_id"], name: "index_notices_on_user_id", using: :btree

  create_table "participants", force: :cascade do |t|
    t.string   "name",                limit: 255
    t.string   "university",          limit: 255
    t.string   "contact",             limit: 255
    t.text     "description",         limit: 65535
    t.string   "avatar_file_name",    limit: 255
    t.string   "avatar_content_type", limit: 255
    t.integer  "avatar_file_size",    limit: 4
    t.datetime "avatar_updated_at"
    t.datetime "created_at",                        null: false
    t.datetime "updated_at",                        null: false
    t.string   "slug",                limit: 255
  end

  add_index "participants", ["name"], name: "index_participants_on_name", unique: true, using: :btree
  add_index "participants", ["slug"], name: "index_participants_on_slug", unique: true, using: :btree

  create_table "participations", force: :cascade do |t|
    t.string   "name",           limit: 255
    t.string   "ca_1",           limit: 255
    t.string   "ca_2",           limit: 255
    t.integer  "user_id",        limit: 4
    t.integer  "edition_id",     limit: 4
    t.integer  "participant_id", limit: 4
    t.datetime "created_at",                 null: false
    t.datetime "updated_at",                 null: false
    t.string   "slug",           limit: 255
  end

  add_index "participations", ["edition_id"], name: "index_participations_on_edition_id", using: :btree
  add_index "participations", ["participant_id"], name: "index_participations_on_participant_id", using: :btree
  add_index "participations", ["slug"], name: "index_participations_on_slug", unique: true, using: :btree
  add_index "participations", ["user_id"], name: "index_participations_on_user_id", using: :btree

  create_table "percussionists", force: :cascade do |t|
    t.string   "name",                          limit: 255
    t.string   "nickname",                      limit: 255
    t.string   "ra",                            limit: 255
    t.string   "instrument",                    limit: 255
    t.string   "enrollment_hash",               limit: 255
    t.string   "enrollment_photo_file_name",    limit: 255
    t.string   "enrollment_photo_content_type", limit: 255
    t.integer  "enrollment_photo_file_size",    limit: 4
    t.datetime "enrollment_photo_updated_at"
    t.string   "document_file_name",            limit: 255
    t.string   "document_content_type",         limit: 255
    t.integer  "document_file_size",            limit: 4
    t.datetime "document_updated_at"
    t.string   "note",                          limit: 255
    t.string   "moderator_note",                limit: 255
    t.string   "analyst_note",                  limit: 255
    t.integer  "regular",                       limit: 4
    t.boolean  "present",                       limit: 1
    t.boolean  "gender",                        limit: 1
    t.boolean  "freshman",                      limit: 1
    t.string   "course",                        limit: 255
    t.integer  "participation_id",              limit: 4
    t.datetime "created_at",                                null: false
    t.datetime "updated_at",                                null: false
    t.string   "slug",                          limit: 255
  end

  add_index "percussionists", ["participation_id"], name: "index_percussionists_on_participation_id", using: :btree
  add_index "percussionists", ["slug"], name: "index_percussionists_on_slug", unique: true, using: :btree

  create_table "users", force: :cascade do |t|
    t.string   "email",                  limit: 255, default: "",    null: false
    t.string   "encrypted_password",     limit: 255, default: "",    null: false
    t.string   "reset_password_token",   limit: 255
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.integer  "sign_in_count",          limit: 4,   default: 0,     null: false
    t.datetime "current_sign_in_at"
    t.datetime "last_sign_in_at"
    t.string   "current_sign_in_ip",     limit: 255
    t.string   "last_sign_in_ip",        limit: 255
    t.string   "avatar_file_name",       limit: 255
    t.string   "avatar_content_type",    limit: 255
    t.integer  "avatar_file_size",       limit: 4
    t.datetime "avatar_updated_at"
    t.string   "name",                   limit: 255,                 null: false
    t.string   "nickname",               limit: 255
    t.boolean  "gender",                 limit: 1,   default: false
    t.integer  "role",                   limit: 4,   default: 0
    t.string   "confirmation_token",     limit: 255
    t.datetime "confirmed_at"
    t.datetime "confirmation_sent_at"
    t.string   "unconfirmed_email",      limit: 255
    t.datetime "created_at",                                         null: false
    t.datetime "updated_at",                                         null: false
  end

  add_index "users", ["email"], name: "index_users_on_email", unique: true, using: :btree
  add_index "users", ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true, using: :btree

  create_table "version_associations", force: :cascade do |t|
    t.integer "version_id",       limit: 4
    t.string  "foreign_key_name", limit: 255, null: false
    t.integer "foreign_key_id",   limit: 4
  end

  add_index "version_associations", ["foreign_key_name", "foreign_key_id"], name: "index_version_associations_on_foreign_key", using: :btree
  add_index "version_associations", ["version_id"], name: "index_version_associations_on_version_id", using: :btree

  create_table "versions", force: :cascade do |t|
    t.string   "item_type",      limit: 255,   null: false
    t.integer  "item_id",        limit: 4,     null: false
    t.string   "event",          limit: 255,   null: false
    t.string   "whodunnit",      limit: 255
    t.text     "object",         limit: 65535
    t.datetime "created_at"
    t.text     "object_changes", limit: 65535
    t.integer  "transaction_id", limit: 4
  end

  add_index "versions", ["transaction_id"], name: "index_versions_on_transaction_id", using: :btree

  add_foreign_key "notices", "users"
  add_foreign_key "participations", "editions"
  add_foreign_key "participations", "participants"
  add_foreign_key "participations", "users"
  add_foreign_key "percussionists", "participations"
end
