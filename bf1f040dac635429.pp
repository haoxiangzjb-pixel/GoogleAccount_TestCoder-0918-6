class { 'nginx':
  ensure   => present,
  service_ensure => running,
}

service { 'nginx':
  ensure     => running,
  enable     => true,
  require    => Class['nginx'],
}
