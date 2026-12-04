# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here is idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Users
michelle = User.find_or_create_by!(email: "michelle@industroplumbers.co.za") do |u|
  u.name = "Michelle"
  u.password = "password123"
  u.password_confirmation = "password123"
  u.role = :super_admin
  u.phone_number = "+27821234567"
end

michael = User.find_or_create_by!(email: "michael@industroplumbers.co.za") do |u|
  u.name = "Michael"
  u.password = "password123"
  u.password_confirmation = "password123"
  u.role = :scheduler
  u.phone_number = "+27827654321"
end

lee_anne = User.find_or_create_by!(email: "leeanne@industroplumbers.co.za") do |u|
  u.name = "Lee Anne"
  u.password = "password123"
  u.password_confirmation = "password123"
  u.role = :reporter
  u.phone_number = "+27829876543"
end

admin = User.find_or_create_by!(email: "admin@industroplumbers.co.za") do |u|
  u.name = "Admin User"
  u.password = "password123"
  u.password_confirmation = "password123"
  u.role = :admin
  u.phone_number = "+27820000000"
end

accountant = User.find_or_create_by!(email: "accountant@industroplumbers.co.za") do |u|
  u.name = "Accountant User"
  u.password = "password123"
  u.password_confirmation = "password123"
  u.role = :accountant
  u.phone_number = "+27827778888"
end

plumber1 = User.find_or_create_by!(email: "john@industroplumbers.co.za") do |u|
  u.name = "John Plumber"
  u.password = "password123"
  u.password_confirmation = "password123"
  u.role = :plumber
  u.phone_number = "+27821112222"
end

plumber2 = User.find_or_create_by!(email: "jane@industroplumbers.co.za") do |u|
  u.name = "Jane Plumber"
  u.password = "password123"
  u.password_confirmation = "password123"
  u.role = :plumber
  u.phone_number = "+27823334444"
end

plumber3 = User.find_or_create_by!(email: "thabo@industroplumbers.co.za") do |u|
  u.name = "Thabo Mokoena"
  u.password = "password123"
  u.password_confirmation = "password123"
  u.role = :plumber
  u.phone_number = "+27825551111"
end

plumber4 = User.find_or_create_by!(email: "sipho@industroplumbers.co.za") do |u|
  u.name = "Sipho Dlamini"
  u.password = "password123"
  u.password_confirmation = "password123"
  u.role = :plumber
  u.phone_number = "+27826662222"
end

plumber5 = User.find_or_create_by!(email: "lerato@industroplumbers.co.za") do |u|
  u.name = "Lerato Khumalo"
  u.password = "password123"
  u.password_confirmation = "password123"
  u.role = :plumber
  u.phone_number = "+27827773333"
end

plumber6 = User.find_or_create_by!(email: "peter@industroplumbers.co.za") do |u|
  u.name = "Peter Naidoo"
  u.password = "password123"
  u.password_confirmation = "password123"
  u.role = :plumber
  u.phone_number = "+27828884444"
end

plumber7 = User.find_or_create_by!(email: "james@industroplumbers.co.za") do |u|
  u.name = "James van der Merwe"
  u.password = "password123"
  u.password_confirmation = "password123"
  u.role = :plumber
  u.phone_number = "+27829995555"
end

plumber8 = User.find_or_create_by!(email: "thandi@industroplumbers.co.za") do |u|
  u.name = "Thandiwe Ndlovu"
  u.password = "password123"
  u.password_confirmation = "password123"
  u.role = :plumber
  u.phone_number = "+27821113333"
end

plumber9 = User.find_or_create_by!(email: "david@industroplumbers.co.za") do |u|
  u.name = "David Pillay"
  u.password = "password123"
  u.password_confirmation = "password123"
  u.role = :plumber
  u.phone_number = "+27822224444"
end

# Sample Jobs
Job.find_or_create_by!(customer_name: "John Smith", address: "123 Main Street, Johannesburg", description: "Leaking kitchen tap", status: :pending, priority: :maintenance, user: michelle)
Job.find_or_create_by!(customer_name: "Sarah Johnson", address: "456 Oak Avenue, Sandton", description: "Burst pipe in bathroom", status: :scheduled, priority: :project, user: michelle, scheduled_date: Date.tomorrow, scheduled_time: "09:00", assigned_to: plumber1)
Job.find_or_create_by!(customer_name: "Mike Williams", address: "789 Pine Road, Randburg", description: "Geyser installation", status: :in_progress, priority: :maintenance, user: michelle, scheduled_date: Date.today, scheduled_time: "10:00", assigned_to: plumber2)
# Bill of Quantities
load Rails.root.join("db/seeds/boq_house_avonmouth.rb")

# Placeholder Clients & Retentions
puts "Creating placeholder clients and retentions..."

clients_data = [
  {
    company: "XYZ Constructions",
    retentions: [
      { project_name: "Addo Lodge", invoice_number: "4231", date_held: "2025-07-24", amount: 238844.55, release_date: "2026-01-24" },
      { project_name: "Addo Lodge", invoice_number: "4793", date_held: "2025-11-01", amount: 61038.06, release_date: "2026-05-01" },
      { project_name: "Cape Town Mall", invoice_number: "5102", date_held: "2025-09-15", amount: 125000.00, release_date: "2026-03-15" }
    ]
  },
  {
    company: "ABC Plumbing",
    retentions: [
      { project_name: "Rosebank Office Park", invoice_number: "3821", date_held: "2025-06-10", amount: 89500.00, release_date: "2025-12-10" },
      { project_name: "Sandton Medical Centre", invoice_number: "4456", date_held: "2025-10-22", amount: 156750.25, release_date: "2026-04-22" }
    ]
  },
  {
    company: "BOLT AND RUN",
    retentions: [
      { project_name: "Durban Harbour Expansion", invoice_number: "2987", date_held: "2025-05-03", amount: 342100.00, release_date: "2025-11-03" },
      { project_name: "Umbilini Bridge", invoice_number: "3345", date_held: "2025-08-18", amount: 78900.50, release_date: "2026-02-18" },
      { project_name: "N3 Highway Upgrade", invoice_number: "4012", date_held: "2025-12-01", amount: 215600.75, release_date: "2026-06-01" }
    ]
  },
  {
    company: "SteelWorks SA",
    retentions: [
      { project_name: "Pretoria Station Refurb", invoice_number: "3567", date_held: "2025-04-12", amount: 95400.00, release_date: "2025-10-12" },
      { project_name: "Midrand Data Centre", invoice_number: "4123", date_held: "2025-09-30", amount: 187250.00, release_date: "2026-03-30" }
    ]
  },
  {
    company: "Greenfield Developers",
    retentions: [
      { project_name: "Waterfall Estate Phase 2", invoice_number: "2789", date_held: "2025-03-05", amount: 143800.00, release_date: "2025-09-05" },
      { project_name: "Fourways Mall Extension", invoice_number: "3234", date_held: "2025-07-14", amount: 267450.00, release_date: "2026-01-14" },
      { project_name: "Bryanston Eco Village", invoice_number: "3678", date_held: "2025-11-20", amount: 98750.25, release_date: "2026-05-20" }
    ]
  }
]

clients_data.each do |client_data|
  client = Client.find_or_create_by!(company: client_data[:company], name: client_data[:company]) do |c|
    c.retention_client = true
  end
  client_data[:retentions].each do |retention_data|
    Retention.find_or_create_by!(
      client: client,
      project_name: retention_data[:project_name],
      invoice_number: retention_data[:invoice_number]
    ) do |r|
      r.client_name = client.name
      r.date_held = Date.parse(retention_data[:date_held])
      r.amount = retention_data[:amount]
      r.release_date = Date.parse(retention_data[:release_date])
    end
  end
end

puts "Created #{Client.count} clients with #{Retention.count} retentions."
