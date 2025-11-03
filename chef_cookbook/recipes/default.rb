# Receita Chef para gerar arquivo de configuração com nome aleatório

# Gerar um nome de arquivo aleatório
random_string = (0...8).map { (65 + rand(26)).chr }.join
output_file = "/tmp/config_#{random_string}.conf"

# Usar o template para gerar o arquivo de configuração
template output_file do
  source 'config.erb'
  variables(
    app_name: 'TestApp',
    version: '2.1.0',
    debug: true,
    db_host: 'db.example.com',
    db_port: 3306,
    db_name: 'testapp_production',
    server_host: '0.0.0.0',
    server_port: 9000
  )
  owner 'root'
  group 'root'
  mode '0644'
  action :create
end

# Exibir mensagem com o nome do arquivo gerado
ruby_block 'show_output_file' do
  block do
    puts "Arquivo de configuração gerado: #{output_file}"
  end
  action :run
end