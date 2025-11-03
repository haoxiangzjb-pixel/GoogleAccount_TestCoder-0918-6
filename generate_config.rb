#!/usr/bin/env ruby

require 'erb'
require 'securerandom'

# Definir variáveis que seriam usadas no template
app_name = 'TestApp'
version = '2.1.0'
debug = true
db_host = 'db.example.com'
db_port = 3306
db_name = 'testapp_production'
server_host = '0.0.0.0'
server_port = 9000

# Ler o template ERB
template_content = File.read('/workspace/chef_cookbook/templates/config.erb')

# Criar um novo contexto ERB com as variáveis
erb_template = ERB.new(template_content)

# Definir as variáveis no contexto
erb_context = Object.new
erb_context.instance_variable_set(:@app_name, app_name)
erb_context.instance_variable_set(:@version, version)
erb_context.instance_variable_set(:@debug, debug)
erb_context.instance_variable_set(:@db_host, db_host)
erb_context.instance_variable_set(:@db_port, db_port)
erb_context.instance_variable_set(:@db_name, db_name)
erb_context.instance_variable_set(:@server_host, server_host)
erb_context.instance_variable_set(:@server_port, server_port)

# Renderizar o template
rendered_config = erb_context.instance_eval { erb_template.result(binding) }

# Gerar um nome de arquivo aleatório
random_string = (0...8).map { (65 + rand(26)).chr }.join
output_file = "/workspace/config_#{random_string}.conf"

# Escrever o conteúdo no arquivo
File.write(output_file, rendered_config)

puts "Arquivo de configuração gerado: #{output_file}"

# Exibir o conteúdo do arquivo gerado
puts "\nConteúdo do arquivo:"
puts File.read(output_file)