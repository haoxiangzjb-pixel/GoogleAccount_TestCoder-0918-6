#!/usr/bin/env ruby

# Simulação simples do comportamento do Chef para gerar o arquivo de configuração

# Ler o template
template_content = File.read('/workspace/chef_cookbook/templates/config.erb')

# Substituir as variáveis no template
server_name = 'myserver'
port = 8080
database_host = 'localhost'
debug_mode = true
generated_at = Time.now

# Gerar um nome aleatório para o arquivo de configuração
random_name = "config_#{rand(36**10).to_s(36)}"

# Substituir as variáveis no template
rendered_content = template_content.gsub('<%= @server_name %>', server_name.to_s)
                                  .gsub('<%= @port %>', port.to_s)
                                  .gsub('<%= @database_host %>', database_host.to_s)
                                  .gsub('<%= @debug_mode %>', debug_mode.to_s)
                                  .gsub('<%= Time.now %>', generated_at.to_s)

# Salvar o arquivo gerado com o nome aleatório
output_file = "/workspace/#{random_name}.conf"
File.write(output_file, rendered_content)

puts "Arquivo de configuração gerado com sucesso: #{output_file}"