# Chef recipe to create a user

# Define a user resource to create a new user account
user 'example_user' do
  comment 'Example User Account'
  uid 1001
  gid 'users'
  home '/home/example_user'
  shell '/bin/bash'
  password '$1$hashed_password$example'  # This should be a properly hashed password
  action :create
end

# Create the user's home directory
directory '/home/example_user' do
  owner 'example_user'
  group 'users'
  mode '0755'
  action :create
  recursive true
end

# Add the user to additional groups if needed
group 'additional_group' do
  action :modify
  members 'example_user'
  append true
end