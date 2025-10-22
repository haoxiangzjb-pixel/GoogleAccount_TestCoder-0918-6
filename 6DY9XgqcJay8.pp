# Puppet class for network configuration
class network_config (
  String $hostname = $facts['hostname'],
  Optional[Hash] $interfaces = undef,
  Optional[Hash] $dns = undef,
) {
  # Set the system hostname
  file { '/etc/hostname':
    ensure  => file,
    content => "${hostname}\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Configure network interfaces if specified
  if $interfaces {
    $interfaces.each |$interface_name, $interface_config| {
      # Create interface configuration file
      file { "/etc/network/interfaces.d/${interface_name}":
        ensure  => file,
        content => template('network_config/interface.erb'),
        owner   => 'root',
        group   => 'root',
        mode    => '0644',
      }
    }
  }

  # Configure DNS settings if specified
  if $dns {
    $dns_servers = $dns['servers'] ? {
      Hash => $dns['servers'].values,
      Array => $dns['servers'],
      default => [],
    }
    
    $search_domains = $dns['search'] ? {
      Hash => $dns['search'].values,
      Array => $dns['search'],
      default => [],
    }

    file { '/etc/resolv.conf':
      ensure  => file,
      content => epp('network_config/resolv.conf.epp'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }

  # Manage network service
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [File['/etc/hostname']],
  }
}

# Example usage:
# class { 'network_config':
#   hostname => 'myserver.example.com',
#   interfaces => {
#     'eth0' => {
#       'ipaddress' => '192.168.1.10',
#       'netmask'   => '255.255.255.0',
#       'gateway'   => '192.168.1.1',
#     },
#   },
#   dns => {
#     'servers' => ['8.8.8.8', '8.8.4.4'],
#     'search'  => ['example.com'],
#   },
# }