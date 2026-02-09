# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

puts "Clearing existing data..."
Comment.destroy_all
Ticket.destroy_all

puts "Creating tickets..."

# Ticket 1 - New
ticket1 = Ticket.create!(
  title: "Login page not responding",
  description: "Users are reporting that the login page becomes unresponsive after entering credentials. This happens intermittently on Chrome and Firefox browsers.",
  status: :new_ticket
)

ticket1.comments.create!(content: "I've confirmed this issue. It seems to happen when the server is under heavy load.")
ticket1.comments.create!(content: "Could this be related to the recent authentication service update?")

# Ticket 2 - In Progress
ticket2 = Ticket.create!(
  title: "Dashboard charts not rendering correctly",
  description: "The analytics dashboard charts are not displaying properly on mobile devices. The data is correct but the visualization is broken on screens smaller than 768px.",
  status: :in_progress
)

ticket2.comments.create!(content: "Started investigating. The issue appears to be with the chart library's responsive settings.")
ticket2.comments.create!(content: "Found the solution! Updating the chart configuration now.")
ticket2.comments.create!(content: "Testing the fix on multiple devices before deploying.")

# Ticket 3 - Done
ticket3 = Ticket.create!(
  title: "Email notifications not being sent",
  description: "Users are not receiving email notifications for new messages. The notification settings are enabled but emails are not arriving.",
  status: :done
)

ticket3.comments.create!(content: "Checked the email service logs. The SMTP configuration was incorrect.")
ticket3.comments.create!(content: "Fixed the SMTP settings and tested. Emails are now being sent successfully.")
ticket3.comments.create!(content: "Verified with multiple test accounts. Issue resolved!")

# Ticket 4 - New
ticket4 = Ticket.create!(
  title: "Add dark mode support",
  description: "Users are requesting a dark mode option for the application. This would improve usability during evening hours and reduce eye strain.",
  status: :new_ticket
)

# Ticket 5 - In Progress
ticket5 = Ticket.create!(
  title: "Performance optimization needed",
  description: "The application becomes slow when processing large datasets. We need to optimize database queries and implement caching strategies.",
  status: :in_progress
)

ticket5.comments.create!(content: "Profiled the application and identified slow queries. Adding database indexes now.")

puts "Seed data created successfully!"
puts "Created #{Ticket.count} tickets with #{Comment.count} comments."
