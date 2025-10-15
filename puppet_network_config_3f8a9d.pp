# Puppet class for network configuration
class network_config (
  # Default parameters for network configuration
  String $hostname = $facts['hostname'],
  String $domain = 'example.com',
  Array[String] $dns_servers = ['8.8.8.8', '8.8.4.4'],
  String $gateway = '192.168.1.1',
) {
  
  # Set the hostname
  file { '/etc/hostname':
    ensure  => file,
    content => "${hostname}.${domain}\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Configure hosts file
  file { '/etc/hosts':
    ensure  => file,
    content => "
127.0.0.1   localhost
127.0.1.1   ${hostname}.${domain} ${hostname}
::1         localhost ip6-localhost ip6-loopback
ff02::1     ip6-allnodes
ff02::2     ip6-allrouters
",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Configure DNS servers
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp("--- 
<% $dns_servers.each |String $server| { -%>
nameserver <%= $server %>
<% } -%>
domain <%= $domain %>
search <%= $domain %>
"),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Example network interface configuration (eth0)
  # This is a basic example - real configuration would depend on the OS
  file { '/etc/network/interfaces.d/eth0':
    ensure  => file,
    content => "# Configured by Puppet
auto eth0
iface eth0 inet static
    address <%= $facts['networking']['interfaces']['eth0']['ip'] %>
    netmask <%= $facts['networking']['interfaces']['eth0']['netmask'] %>
    gateway <%= $gateway %>
    dns-nameservers <%= join($dns_servers, ' ') %>
    dns-domain <%= $domain %>
",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => File['/etc/network/interfaces'],
  }

  # Ensure network interfaces file exists
  file { '/etc/network/interfaces':
    ensure  => file,
    content => "# Configured by Puppet
source /etc/network/interfaces.d/*
",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
}

# Example usage of the class
# include network_config
# 
# Or with parameters:
# class { 'network_config':
#   hostname    => 'myserver',
#   domain      => 'mycompany.com',
#   dns_servers => ['1.1.1.1', '1.0.0.1'],
#   gateway     => '192.168.0.1',
# }