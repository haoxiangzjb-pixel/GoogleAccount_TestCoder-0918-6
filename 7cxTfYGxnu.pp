# Puppet manifest to install Apache web server
class apache_install {
  # Install Apache package
  package { 'apache2':
    ensure => installed,
    before => Service['apache2'],
  }

  # Ensure Apache service is running and enabled
  service { 'apache2':
    ensure  => running,
    enable  => true,
    require => Package['apache2'],
  }

  # Create a basic index.html file
  file { '/var/www/html/index.html':
    ensure  => file,
    content => '<html><head><title>Apache is running!</title></head><body><h1>Success: Apache web server is running</h1></body></html>',
    require => Service['apache2'],
  }
}

# Apply the class
include apache_install