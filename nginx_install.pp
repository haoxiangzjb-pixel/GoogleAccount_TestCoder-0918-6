# Puppet manifest to install Nginx server
class nginx {
  package { 'nginx':
    ensure => installed,
  }

  service { 'nginx':
    ensure  => running,
    enable  => true,
    require => Package['nginx'],
  }

  # Ensure the default configuration is in place
  file { '/etc/nginx/sites-available/default':
    ensure  => file,
    require => Package['nginx'],
  }
}

# Include the nginx class
include nginx