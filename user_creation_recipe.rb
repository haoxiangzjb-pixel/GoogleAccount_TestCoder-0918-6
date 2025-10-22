# Chef recipe to create a user

user 'example_user' do
  comment 'Example User'
  uid 1234
  gid 'users'
  home '/home/example_user'
  shell '/bin/bash'
  password '$1$some_hash$some_hash_value'  # This is a placeholder hash
  action [:create, :manage]
end

# Ensure the user's home directory is created
directory '/home/example_user' do
  owner 'example_user'
  group 'users'
  mode '0755'
  action :create
  recursive true
end