# Recipe para gerar arquivo de configuração com nome aleatório usando template

# Gerar um nome aleatório para o arquivo de configuração
random_name = "config_#{rand(36**10).to_s(36)}"

# Usar o resource template para gerar o arquivo de configuração
template "/workspace/#{random_name}.conf" do
  source 'config.erb'
  variables(
    server_name: 'myserver',
    port: 8080,
    database_host: 'localhost',
    debug_mode: true
  )
  action :create
end