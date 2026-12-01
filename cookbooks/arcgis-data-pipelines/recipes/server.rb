#
# Cookbook Name:: arcgis-data-pipelines
# Recipe:: server
#
# Copyright 2026 Esri
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

include_recipe 'arcgis-data-pipelines::install_server'

arcgis_data_pipelines_server 'Authorize ArcGIS Data Pipelines Server' do
  authorization_file node['arcgis']['data_pipelines_server']['authorization_file']
  authorization_file_version node['arcgis']['data_pipelines_server']['authorization_file_version']
  authorization_options node['arcgis']['data_pipelines_server']['authorization_options']
  retries 2
  retry_delay 30
  notifies :stop, 'arcgis_data_pipelines_server[Stop ArcGIS Data Pipelines Server]', :immediately
  action :authorize
end

# Set hostname in hostname.properties file
template ::File.join(node['arcgis']['data_pipelines_server']['install_dir'],
                     node['arcgis']['data_pipelines_server']['install_subdir'],
                     'framework', 'etc', 'hostname.properties') do
  source 'hostname.properties.erb'
  owner node['arcgis']['run_as_user']
  group node['arcgis']['run_as_group']
  variables ( {:hostname => node['arcgis']['data_pipelines_server']['hostname']} )
  notifies :stop, 'arcgis_data_pipelines_server[Stop ArcGIS Data Pipelines Server]', :immediately
  notifies :delete, 'directory[Delete ArcGIS Data Pipelines Server certificates directory]', :immediately
  not_if { node['arcgis']['data_pipelines_server']['hostname'].empty? }
end

# Restart ArcGIS Data Pipelines Server
arcgis_data_pipelines_server 'Stop ArcGIS Data Pipelines Server' do
  install_dir node['arcgis']['data_pipelines_server']['install_dir']
  action :nothing
end

# Delete SSL certificates issued to the old hostname to make ArcGIS Data Pipelines Server
# recreate the certificates for hostname set in hostname.properties file.
directory 'Delete ArcGIS Data Pipelines Server certificates directory' do
  path ::File.join(node['arcgis']['data_pipelines_server']['install_dir'],
                   node['arcgis']['data_pipelines_server']['install_subdir'],
                   'framework', 'etc', 'certificates')
  # Do not delete certificates directory if ArcGIS Data Pipelines Server site already exists.
  not_if { ::File.exist?(::File.join(node['arcgis']['data_pipelines_server']['install_dir'],
                                     node['arcgis']['data_pipelines_server']['install_subdir'],
                                     'framework', 'etc', 'config-store-connection.json')) }
  recursive true
  action :nothing
end

arcgis_data_pipelines_server 'Start ArcGIS Data Pipelines Server' do
  install_dir node['arcgis']['data_pipelines_server']['install_dir']
  action :start
end

directory node['arcgis']['data_pipelines_server']['directories_root'] do
  owner node['arcgis']['run_as_user']
  if node['platform'] != 'windows'
    mode '0700'
  end
  recursive true
  not_if { node['arcgis']['data_pipelines_server']['directories_root'].start_with?('\\\\') ||
           node['arcgis']['data_pipelines_server']['directories_root'].start_with?('/net/') }
  action :create
end

# Create configuration store directory
directory node['arcgis']['data_pipelines_server']['config_store_connection_string'] do
  owner node['arcgis']['run_as_user']
  if node['platform'] != 'windows'
    mode '0700'
  end
  recursive true
  only_if { node['arcgis']['data_pipelines_server']['config_store_type'] == 'FILESYSTEM'}
  not_if { node['arcgis']['data_pipelines_server']['config_store_connection_string'].start_with?('\\\\') ||
           node['arcgis']['data_pipelines_server']['config_store_connection_string'].start_with?('/net/') }
  action :create
end

# Create local server logs directory
directory node['arcgis']['data_pipelines_server']['log_dir'] do
  owner node['arcgis']['run_as_user']
  if node['platform'] != 'windows'
    mode '0700'
  end
  recursive true
  not_if { node['arcgis']['data_pipelines_server']['log_dir'].start_with?('\\\\') ||
           node['arcgis']['data_pipelines_server']['log_dir'].start_with?('/net/') }
  action :create
end

arcgis_data_pipelines_server 'Create ArcGIS Data Pipelines Server site' do
  server_url node['arcgis']['data_pipelines_server']['url']
  username node['arcgis']['data_pipelines_server']['admin_username']
  password node['arcgis']['data_pipelines_server']['admin_password']
  server_directories_root node['arcgis']['data_pipelines_server']['directories_root']
  config_store_connection_string node['arcgis']['data_pipelines_server']['config_store_connection_string']
  config_store_class_name node['arcgis']['data_pipelines_server']['config_store_class_name']
  config_store_type node['arcgis']['data_pipelines_server']['config_store_type']
  log_level node['arcgis']['data_pipelines_server']['log_level']
  log_dir node['arcgis']['data_pipelines_server']['log_dir']
  max_log_file_age node['arcgis']['data_pipelines_server']['max_log_file_age']
  retries 5
  retry_delay 30
  action :create_site
end

arcgis_data_pipelines_server 'Set ArcGIS Data Pipelines Server system properties' do
  server_url node['arcgis']['data_pipelines_server']['url']
  username node['arcgis']['data_pipelines_server']['admin_username']
  password node['arcgis']['data_pipelines_server']['admin_password']
  system_properties node['arcgis']['data_pipelines_server']['system_properties']
  retries 5
  retry_delay 30
  action :set_system_properties
end

arcgis_data_pipelines_server 'Configure HTTPS' do
  server_url node['arcgis']['data_pipelines_server']['url']
  username node['arcgis']['data_pipelines_server']['admin_username']
  password node['arcgis']['data_pipelines_server']['admin_password']
  keystore_file node['arcgis']['data_pipelines_server']['keystore_file']
  keystore_password node['arcgis']['data_pipelines_server']['keystore_password']
  cert_alias node['arcgis']['data_pipelines_server']['cert_alias']
  root_cert node['arcgis']['data_pipelines_server']['root_cert']
  root_cert_alias node['arcgis']['data_pipelines_server']['root_cert_alias']
  import_certificate_chain node['arcgis']['data_pipelines_server']['import_certificate_chain']
  retries 5
  retry_delay 30
  not_if { node['arcgis']['data_pipelines_server']['keystore_file'].empty? &&
           node['arcgis']['data_pipelines_server']['root_cert'].empty? }
  action :configure_https
end