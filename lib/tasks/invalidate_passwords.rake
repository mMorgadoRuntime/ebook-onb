namespace :passwords do
  desc "Invalidate password after 6 months"
  task invalidate: :environment do
    User.where("password_updated_at < ?", 6.months.ago).find_each do |user|
      user.update(password: nil, password_confirmation: nil)
      puts "Invalidated password for user #{user.username} (ID: #{user.id})"
    end
  end
end
