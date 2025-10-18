# Install and configure Apache using Puppet
class { 'apache':
  ensure => installed,
  service_ensure => running,
  service_enable => true,
}

# Create a basic virtual host
apache::vhost { 'default':
  port    => '80',
  docroot => '/var/www/html',
}