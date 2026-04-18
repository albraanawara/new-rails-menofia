# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
u1 = User.create!(name: "A", email: "a@test.com")
u2 = User.create!(name: "B", email: "b@test.com")

p1 = Post.create!(title: "Test", body: "Hello", creator: u1)

PostEditor.create!(post: p1, editor_id: u2.id)