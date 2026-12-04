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

ActiveRecord::Schema[8.1].define(version: 2026_12_04_092350) do
  create_table "addresses", force: :cascade do |t|
    t.text "address"
    t.integer "client_id", null: false
    t.datetime "created_at", null: false
    t.boolean "is_default", default: false
    t.string "label", default: "Other"
    t.datetime "updated_at", null: false
    t.index ["client_id"], name: "index_addresses_on_client_id"
  end

  create_table "boq_items", force: :cascade do |t|
    t.decimal "bill_qty"
    t.integer "boq_id", null: false
    t.decimal "claimed_qty"
    t.datetime "created_at", null: false
    t.text "description"
    t.string "item_code"
    t.string "page"
    t.integer "position"
    t.decimal "rate"
    t.string "row_type", default: "item"
    t.decimal "total"
    t.boolean "total_formula", default: true
    t.string "unit"
    t.datetime "updated_at", null: false
    t.index ["boq_id", "position"], name: "index_boq_items_on_boq_id_and_position"
    t.index ["boq_id"], name: "index_boq_items_on_boq_id"
  end

  create_table "boqs", force: :cascade do |t|
    t.string "attention"
    t.string "boq_number"
    t.decimal "claim_1_amount", precision: 12, scale: 2
    t.string "claim_1_label"
    t.decimal "claim_2_amount", precision: 12, scale: 2
    t.string "claim_2_label"
    t.decimal "claim_3_amount", precision: 12, scale: 2
    t.string "claim_3_label"
    t.decimal "claim_4_amount", precision: 12, scale: 2
    t.string "claim_4_label"
    t.string "company"
    t.datetime "created_at", null: false
    t.integer "created_by_id"
    t.string "email_address"
    t.integer "job_id"
    t.string "project_title"
    t.string "property"
    t.string "sheet_name"
    t.integer "status"
    t.string "subject"
    t.decimal "subtotal"
    t.decimal "total_including_vat"
    t.datetime "updated_at", null: false
    t.decimal "vat_amount"
    t.decimal "vat_rate"
    t.index ["created_by_id"], name: "index_boqs_on_created_by_id"
    t.index ["job_id"], name: "index_boqs_on_job_id"
  end

  create_table "chat_messages", force: :cascade do |t|
    t.text "content", null: false
    t.string "conversation_id"
    t.datetime "created_at", null: false
    t.string "model"
    t.string "role", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id", "conversation_id"], name: "index_chat_messages_on_user_id_and_conversation_id"
    t.index ["user_id", "created_at"], name: "index_chat_messages_on_user_id_and_created_at"
    t.index ["user_id"], name: "index_chat_messages_on_user_id"
  end

  create_table "claims", force: :cascade do |t|
    t.decimal "amount", precision: 12, scale: 2, null: false
    t.date "claim_date", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.integer "job_id", null: false
    t.string "reference"
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["job_id"], name: "index_claims_on_job_id"
    t.index ["status"], name: "index_claims_on_status"
  end

  create_table "clients", force: :cascade do |t|
    t.text "address"
    t.string "company"
    t.string "contact_person"
    t.datetime "created_at", null: false
    t.string "customer_code"
    t.text "delivery_address"
    t.string "email"
    t.string "first_name"
    t.string "last_name"
    t.string "name", null: false
    t.string "phone_number"
    t.text "postal_address"
    t.string "primary_contact_mobile"
    t.boolean "retention_client", default: false, null: false
    t.datetime "updated_at", null: false
    t.index ["customer_code"], name: "index_clients_on_customer_code"
    t.index ["name"], name: "index_clients_on_name"
    t.index ["retention_client"], name: "index_clients_on_retention_client"
  end

  create_table "digital_job_card_materials", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "digital_job_card_id", null: false
    t.decimal "hours_worked", default: "1.0", null: false
    t.integer "inventory_item_id"
    t.boolean "is_labor", default: false
    t.decimal "labor_rate", precision: 10, scale: 2, default: "0.0"
    t.decimal "markup", precision: 5, scale: 2, default: "0.0"
    t.string "material_name"
    t.decimal "quantity", precision: 10, scale: 4, default: "0.0"
    t.decimal "total_price", precision: 10, scale: 2, default: "0.0"
    t.decimal "unit_price", precision: 10, scale: 2, default: "0.0"
    t.datetime "updated_at", null: false
    t.index ["digital_job_card_id"], name: "index_digital_job_card_materials_on_digital_job_card_id"
    t.index ["inventory_item_id"], name: "index_digital_job_card_materials_on_inventory_item_id"
  end

  create_table "digital_job_cards", force: :cascade do |t|
    t.text "address"
    t.integer "client_id"
    t.string "client_name"
    t.datetime "created_at", null: false
    t.date "date"
    t.text "description"
    t.integer "job_id"
    t.time "time_finish"
    t.time "time_start"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["client_id"], name: "index_digital_job_cards_on_client_id"
    t.index ["job_id"], name: "index_digital_job_cards_on_job_id"
    t.index ["user_id"], name: "index_digital_job_cards_on_user_id"
  end

  create_table "inventory_items", force: :cascade do |t|
    t.string "code", null: false
    t.decimal "cost_price", precision: 10, scale: 2
    t.datetime "created_at", null: false
    t.string "created_by"
    t.text "description"
    t.boolean "is_active", default: true, null: false
    t.boolean "is_quantity_tracked", default: true, null: false
    t.boolean "is_serializable", default: false, null: false
    t.decimal "list_price", precision: 10, scale: 2
    t.string "modified_by"
    t.string "name", null: false
    t.decimal "replacement_percentage", precision: 5, scale: 2
    t.string "stock_item_type"
    t.decimal "total_stock_quantity", precision: 12, scale: 2, default: "0.0"
    t.string "unit"
    t.decimal "unit_price", precision: 10, scale: 2
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_inventory_items_on_code", unique: true
    t.index ["is_active"], name: "index_inventory_items_on_is_active"
  end

  create_table "jobs", force: :cascade do |t|
    t.text "address"
    t.integer "assigned_to_id"
    t.datetime "cancelled_at"
    t.integer "client_id"
    t.datetime "completed_at"
    t.string "contact_number"
    t.string "contact_person"
    t.datetime "created_at", null: false
    t.string "customer_code"
    t.string "customer_name"
    t.text "description"
    t.string "email"
    t.string "invoice_number"
    t.boolean "is_project", default: false, null: false
    t.string "job_number"
    t.text "notes"
    t.text "postal_address"
    t.integer "priority"
    t.date "scheduled_date"
    t.date "scheduled_end_date"
    t.time "scheduled_time"
    t.integer "status"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.datetime "whatsapp_sent_at"
    t.index ["assigned_to_id"], name: "index_jobs_on_assigned_to_id"
    t.index ["client_id"], name: "index_jobs_on_client_id"
    t.index ["is_project"], name: "index_jobs_on_is_project"
    t.index ["user_id"], name: "index_jobs_on_user_id"
  end

  create_table "notification_dismissals", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "notification_id", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["notification_id"], name: "index_notification_dismissals_on_notification_id"
    t.index ["user_id", "notification_id"], name: "index_notification_dismissals_on_user_id_and_notification_id", unique: true
    t.index ["user_id"], name: "index_notification_dismissals_on_user_id"
  end

  create_table "notifications", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "image_url"
    t.date "release_date"
    t.text "show_from"
    t.string "title"
    t.datetime "updated_at", null: false
  end

  create_table "people", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.string "phone_number"
    t.datetime "updated_at", null: false
  end

  create_table "planner_entries", force: :cascade do |t|
    t.integer "assigned_to_id"
    t.string "category", default: "other"
    t.datetime "created_at", null: false
    t.integer "created_by_id", null: false
    t.text "description"
    t.date "entry_date", null: false
    t.time "entry_time"
    t.text "notes"
    t.string "status", default: "to_do"
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.datetime "whatsapp_sent_at"
    t.index ["assigned_to_id"], name: "index_planner_entries_on_assigned_to_id"
    t.index ["category"], name: "index_planner_entries_on_category"
    t.index ["created_by_id"], name: "index_planner_entries_on_created_by_id"
    t.index ["entry_date"], name: "index_planner_entries_on_entry_date"
    t.index ["status"], name: "index_planner_entries_on_status"
  end

  create_table "posts", force: :cascade do |t|
    t.text "author"
    t.text "body"
    t.datetime "created_at", null: false
    t.string "title"
    t.datetime "updated_at", null: false
  end

  create_table "purchase_order_items", force: :cascade do |t|
    t.string "code"
    t.datetime "created_at", null: false
    t.string "description"
    t.integer "inventory_item_id"
    t.integer "purchase_order_id", null: false
    t.decimal "quantity", precision: 12, scale: 4
    t.decimal "total"
    t.decimal "unit_price"
    t.datetime "updated_at", null: false
    t.index ["inventory_item_id"], name: "index_purchase_order_items_on_inventory_item_id"
    t.index ["purchase_order_id"], name: "index_purchase_order_items_on_purchase_order_id"
  end

  create_table "purchase_orders", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "created_by_id", null: false
    t.date "expected_delivery"
    t.integer "job_id", null: false
    t.text "notes"
    t.date "order_date"
    t.string "po_number"
    t.string "supplier_contact"
    t.integer "supplier_id"
    t.string "supplier_name"
    t.decimal "total_amount"
    t.datetime "updated_at", null: false
    t.decimal "vat_rate", precision: 5, scale: 2, default: "15.0", null: false
    t.index ["created_by_id"], name: "index_purchase_orders_on_created_by_id"
    t.index ["job_id"], name: "index_purchase_orders_on_job_id"
    t.index ["supplier_id"], name: "index_purchase_orders_on_supplier_id"
  end

  create_table "quote_items", force: :cascade do |t|
    t.string "code"
    t.datetime "created_at", null: false
    t.text "description"
    t.integer "inventory_item_id"
    t.decimal "quantity", precision: 12, scale: 4, default: "0.0", null: false
    t.integer "quote_id", null: false
    t.decimal "total_price", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "unit_price", precision: 10, scale: 2, default: "0.0", null: false
    t.datetime "updated_at", null: false
    t.index ["inventory_item_id"], name: "index_quote_items_on_inventory_item_id"
    t.index ["quote_id"], name: "index_quote_items_on_quote_id"
  end

  create_table "quotes", force: :cascade do |t|
    t.string "attention"
    t.string "company"
    t.datetime "created_at", null: false
    t.integer "created_by_id"
    t.string "email_address"
    t.integer "job_id"
    t.text "notes"
    t.string "property"
    t.date "quote_date"
    t.string "quote_number", null: false
    t.integer "status", default: 0, null: false
    t.string "subject"
    t.decimal "subtotal", precision: 12, scale: 2, default: "0.0"
    t.text "terms"
    t.datetime "updated_at", null: false
    t.date "valid_until"
    t.decimal "vat_rate", precision: 5, scale: 2, default: "15.0", null: false
    t.index ["created_by_id"], name: "index_quotes_on_created_by_id"
    t.index ["job_id"], name: "index_quotes_on_job_id"
    t.index ["quote_number"], name: "index_quotes_on_quote_number", unique: true
  end

  create_table "reports", force: :cascade do |t|
    t.integer "category", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "role", null: false
    t.integer "status", default: 0, null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_reports_on_user_id"
  end

  create_table "retentions", force: :cascade do |t|
    t.decimal "amount", precision: 12, scale: 2, null: false
    t.integer "client_id"
    t.string "client_name"
    t.datetime "created_at", null: false
    t.date "date_held", null: false
    t.string "invoice_number"
    t.string "project_name", null: false
    t.date "release_date", null: false
    t.datetime "updated_at", null: false
    t.index ["client_id"], name: "index_retentions_on_client_id"
    t.index ["release_date"], name: "index_retentions_on_release_date"
  end

  create_table "settings", force: :cascade do |t|
    t.boolean "allow_client_deletion", default: true
    t.boolean "allow_inventory_deletion", default: true
    t.boolean "allow_supplier_deletion", default: true
    t.string "company_name"
    t.datetime "created_at", null: false
    t.string "default_job_priority"
    t.string "notification_email"
    t.string "openrouter_api_key"
    t.datetime "updated_at", null: false
    t.string "whatsapp_api_key"
    t.string "whatsapp_phone_id"
    t.time "working_hours_end"
    t.time "working_hours_start"
  end

  create_table "suppliers", force: :cascade do |t|
    t.text "address"
    t.string "contact_person"
    t.datetime "created_at", null: false
    t.string "email"
    t.string "name", null: false
    t.string "phone"
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_suppliers_on_name"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "dismissed_reminder_ids_raw"
    t.string "email"
    t.string "encrypted_password", default: "", null: false
    t.datetime "last_logged_in_at"
    t.string "name"
    t.integer "person_id", null: false
    t.string "phone_number"
    t.datetime "remember_created_at"
    t.datetime "reminder_dismissed_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.integer "role"
    t.boolean "sidebar_collapsed", default: false
    t.string "theme_preference", default: "light"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["last_logged_in_at"], name: "index_users_on_last_logged_in_at"
    t.index ["person_id", "role"], name: "index_users_on_person_id_and_role", unique: true
    t.index ["person_id"], name: "index_users_on_person_id"
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "vehicle_tools", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.text "notes"
    t.string "quantity"
    t.string "signed_by"
    t.boolean "signed_off", default: false, null: false
    t.date "signed_on"
    t.datetime "updated_at", null: false
    t.integer "vehicle_id", null: false
    t.index ["vehicle_id"], name: "index_vehicle_tools_on_vehicle_id"
  end

  create_table "vehicles", force: :cascade do |t|
    t.string "assistant_name"
    t.datetime "created_at", null: false
    t.string "current_mileage"
    t.date "last_service_date"
    t.text "last_service_notes"
    t.string "name", null: false
    t.string "next_service_due_date"
    t.string "plumber_name"
    t.date "registration_expiry"
    t.string "registration_number"
    t.string "service_mileage"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "addresses", "clients"
  add_foreign_key "boq_items", "boqs"
  add_foreign_key "boqs", "jobs"
  add_foreign_key "chat_messages", "users"
  add_foreign_key "claims", "jobs"
  add_foreign_key "digital_job_card_materials", "digital_job_cards"
  add_foreign_key "digital_job_card_materials", "inventory_items"
  add_foreign_key "digital_job_cards", "clients"
  add_foreign_key "digital_job_cards", "jobs"
  add_foreign_key "digital_job_cards", "users"
  add_foreign_key "jobs", "clients"
  add_foreign_key "jobs", "users"
  add_foreign_key "jobs", "users", column: "assigned_to_id"
  add_foreign_key "notification_dismissals", "notifications"
  add_foreign_key "notification_dismissals", "users"
  add_foreign_key "planner_entries", "users", column: "assigned_to_id"
  add_foreign_key "planner_entries", "users", column: "created_by_id"
  add_foreign_key "purchase_order_items", "inventory_items"
  add_foreign_key "purchase_order_items", "purchase_orders"
  add_foreign_key "purchase_orders", "jobs"
  add_foreign_key "purchase_orders", "suppliers"
  add_foreign_key "purchase_orders", "users", column: "created_by_id"
  add_foreign_key "quote_items", "inventory_items"
  add_foreign_key "quote_items", "quotes"
  add_foreign_key "quotes", "jobs"
  add_foreign_key "quotes", "users", column: "created_by_id"
  add_foreign_key "reports", "users"
  add_foreign_key "retentions", "clients"
  add_foreign_key "users", "people"
  add_foreign_key "vehicle_tools", "vehicles"
end
