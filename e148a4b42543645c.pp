# Puppet manifest to install and configure Nginx server

class { 'nginx':
  ensure   => present,
  manage_repo => true,
}

service { 'nginx':
  ensure     => running,
  enable     => true,
  require    => Class['nginx'],
}

# Default server block configuration
file { '/etc/nginx/sites-available/default':
  ensure  => file,
  owner   => 'root',
  group   => 'root',
  mode    => '0644',
  content => @(EOT)
server {
    listen 80 default_server;
    listen [::]:80 default_server;

    root /var/www/html;
    index index.html index.htm index.nginx-debian.html;

    server_name _;

    location / {
        try_files $uri $uri/ =404;
    }
}
EOT
  require => Class['nginx'],
}
