# Chef recipe to create a user

# Create a user with specified attributes
user 'demo_user' do
  comment 'Demo User for Testing'
  uid 1002
  gid 'users'
  home '/home/demo_user'
  shell '/bin/bash'
  password '$6$salt$hashed_password_example'  # Replace with actual hashed password
  manage_home true
  action :create
end

# Ensure the user's home directory exists with proper permissions
directory '/home/demo_user' do
  owner 'demo_user'
  group 'users'
  mode '0755'
  action :create
  recursive true
end

# Optionally add the user to additional groups
group 'demo_user' do
  members 'demo_user'
  append true
  action :modify
end