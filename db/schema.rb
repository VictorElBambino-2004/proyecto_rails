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

ActiveRecord::Schema[8.1].define(version: 2026_08_01_185419) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "articulos", force: :cascade do |t|
    t.integer "año"
    t.integer "calificacion_producto"
    t.integer "calificacion_vendedor"
    t.text "comentario_producto"
    t.text "comentario_vendedor"
    t.text "contenido"
    t.datetime "created_at", null: false
    t.integer "kilometraje"
    t.string "marca"
    t.string "modelo"
    t.decimal "precio"
    t.string "telefono"
    t.string "titulo"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.boolean "vendido"
    t.index ["user_id"], name: "index_articulos_on_user_id"
  end

  create_table "calificaciones", force: :cascade do |t|
    t.bigint "articulo_id", null: false
    t.text "comentario"
    t.datetime "created_at", null: false
    t.integer "puntuacion"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["articulo_id"], name: "index_calificaciones_on_articulo_id"
    t.index ["user_id"], name: "index_calificaciones_on_user_id"
  end

  create_table "calificacions", force: :cascade do |t|
    t.bigint "articulo_id", null: false
    t.text "comentario"
    t.datetime "created_at", null: false
    t.integer "puntuacion"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["articulo_id"], name: "index_calificacions_on_articulo_id"
    t.index ["user_id"], name: "index_calificacions_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.boolean "admin"
    t.string "codigo_verificacion"
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "nombre"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.string "telefono"
    t.datetime "updated_at", null: false
    t.boolean "verificado"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "articulos", "users"
  add_foreign_key "calificaciones", "articulos"
  add_foreign_key "calificaciones", "users"
  add_foreign_key "calificacions", "articulos"
  add_foreign_key "calificacions", "users"
end
