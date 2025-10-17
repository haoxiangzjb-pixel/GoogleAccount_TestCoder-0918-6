# Chef recipe to install a package
#
# This recipe demonstrates how to install a package using Chef

package 'curl' do
  action :install
end

# Additional example with conditional installation
package 'vim' do
  action :install
  not_if { ::File.exist?('/usr/bin/vim') } # Only install if not already present
end