# Puppet class for network configuration
class network_config (
  # Parameters for network configuration
  String $hostname = $facts['hostname'],
  Optional[Array[String]] $dns_servers = undef,
  Optional[String] $domain = undef,
  Optional[Array[String]] $search_domains = undef,
) {
  # Set the hostname
  file { '/etc/hostname':
    ensure  => file,
    content => "${hostname}\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Configure /etc/hosts file
  file { '/etc/hosts':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('network_config/hosts.erb'),
  }

  # Configure DNS settings if provided
  if $dns_servers {
    file { '/etc/resolv.conf':
      ensure  => file,
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      content => epp('network_config/resolv.conf.epp'),
    }
  }

  # Network interface configuration
  define interface_config (
    String $ip_address,
    String $netmask,
    Optional[String] $gateway = undef,
    Boolean $onboot = true,
    String $bootproto = 'static',
  ) {
    $interface_file = "/etc/sysconfig/network-scripts/ifcfg-${name}"

    file { $interface_file:
      ensure  => file,
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      content => epp('network_config/interface.epp'),
    }

    # Restart network service when interface config changes
    exec { "restart_network_${name}":
      command     => '/bin/systemctl restart network',
      refreshonly => true,
      subscribe   => File[$interface_file],
    }
  }

  # Firewall configuration
  define firewall_rule (
    String $action,
    String $port,
    String $protocol = 'tcp',
    Optional[String] $source = undef,
  ) {
    case $action {
      'allow': {
        # Allow the specified port
        exec { "firewall_allow_${port}":
          command => "/sbin/iptables -A INPUT -p ${protocol} --dport ${port} -j ACCEPT",
          onlyif  => "/sbin/iptables -C INPUT -p ${protocol} --dport ${port} -j ACCEPT || exit 1",
        }
      }
      'deny': {
        # Deny the specified port
        exec { "firewall_deny_${port}":
          command => "/sbin/iptables -A INPUT -p ${protocol} --dport ${port} -j DROP",
          onlyif  => "/sbin/iptables -C INPUT -p ${protocol} --dport ${port} -j DROP || exit 1",
        }
      }
      default: {
        fail("Invalid firewall action: ${action}")
      }
    }
  }
}

# Example usage:
# class { 'network_config':
#   hostname    => 'webserver01',
#   dns_servers => ['8.8.8.8', '8.8.4.4'],
#   domain      => 'example.com',
#   search_domains => ['example.com', 'internal.example.com'],
# }
# 
# network_config::interface_config { 'eth0':
#   ip_address => '192.168.1.10',
#   netmask    => '255.255.255.0',
#   gateway    => '192.168.1.1',
# }
# 
# network_config::firewall_rule { 'allow_http':
#   action => 'allow',
#   port   => '80',
#   protocol => 'tcp',
# }