#!/usr/bin/env crystal

require "time"

# Get current time
current_time = Time.now

# Generate a random filename (8 character hex string)
random_filename = Random::Secure.hex(4) + ".cr"

# Create the Crystal program content
program_content = <<-CRYSTAL
#!/usr/bin/env crystal

puts "Current time: #{current_time}"
CRYSTAL

# Write to the file
File.write(random_filename, program_content)

puts "Created #{random_filename} with current time: #{current_time}"
