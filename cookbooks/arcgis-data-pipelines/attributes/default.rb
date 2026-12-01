#
# Cookbook Name:: arcgis-data-pipelines
# Attributes:: default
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

include_attribute 'arcgis-repository'

default['arcgis']['data_pipelines_server'].tap do |data_pipelines_server|

  data_pipelines_server['wa_name'] = 'datapipelines'

  if node['fqdn'].nil? || node['arcgis']['configure_cloud_settings']
    data_pipelines_server['url'] = "https://#{node['ipaddress']}:14443/arcgis"
    data_pipelines_server['wa_url'] = "https://#{node['ipaddress']}/#{node['arcgis']['data_pipelines_server']['wa_name']}"
    data_pipelines_server['domain_name'] = node['ipaddress']
    data_pipelines_server['hostname'] = node['ipaddress'] 
  else
    data_pipelines_server['url'] = "https://#{node['fqdn']}:14443/arcgis"
    data_pipelines_server['wa_url'] = "https://#{node['fqdn']}/#{node['arcgis']['data_pipelines_server']['wa_name']}"
    data_pipelines_server['domain_name'] = node['fqdn']
    data_pipelines_server['hostname'] = '' # Use the default server machine hostname 
  end

  data_pipelines_server['private_url'] = "https://#{node['arcgis']['data_pipelines_server']['domain_name']}:14443/arcgis"
  data_pipelines_server['web_context_url'] = "https://#{node['arcgis']['data_pipelines_server']['domain_name']}/#{node['arcgis']['data_pipelines_server']['wa_name']}"

  data_pipelines_server['ports'] = '14443'

  data_pipelines_server['authorization_file'] = node['arcgis']['server']['authorization_file']
  data_pipelines_server['authorization_file_version'] = node['arcgis']['server']['authorization_file_version']
  data_pipelines_server['authorization_options'] = ''

  data_pipelines_server['configure_autostart'] = true
  data_pipelines_server['install_system_requirements'] = true

  data_pipelines_server['setup_archive'] = ''

  data_pipelines_server['admin_username'] = 'siteadmin'
  if ENV['ARCGIS_DATA_PIPELINES_SERVER_ADMIN_PASSWORD'].nil?
    data_pipelines_server['admin_password'] = nil
  else
    data_pipelines_server['admin_password'] = ENV['ARCGIS_DATA_PIPELINES_SERVER_ADMIN_PASSWORD']
  end

  data_pipelines_server['config_store_type'] = 'FILESYSTEM'
  data_pipelines_server['config_store_class_name'] = case node['arcgis']['data_pipelines_server']['config_store_type']
                                                     when 'AMAZON'
                                                       'com.esri.arcgis.carbon.persistence.impl.amazon.AmazonConfigPersistence'
                                                     when 'AZURE'
                                                       'com.esri.arcgis.carbon.persistence.impl.azure.AzureConfigPersistence'
                                                     else
                                                       'com.esri.arcgis.carbon.persistence.impl.filesystem.FSConfigPersistence'
                                                     end

  data_pipelines_server['keystore_file'] = ''
  if ENV['ARCGIS_DATA_PIPELINES_SERVER_KEYSTORE_PASSWORD'].nil?
    data_pipelines_server['keystore_password'] = nil
  else
    data_pipelines_server['keystore_password'] = ENV['ARCGIS_DATA_PIPELINES_SERVER_KEYSTORE_PASSWORD']
  end
  data_pipelines_server['cert_alias'] = data_pipelines_server['domain_name']
  data_pipelines_server['root_cert'] = ''
  data_pipelines_server['root_cert_alias'] = ''
  data_pipelines_server['import_certificate_chain'] = true

  data_pipelines_server['log_level'] = 'WARNING'
  data_pipelines_server['max_log_file_age'] = 90

  data_pipelines_server['system_properties'] = {}

  data_pipelines_server['patches'] = []

  case node['platform']
  when 'windows'
    data_pipelines_server['setup'] = ::File.join(node['arcgis']['repository']['setups'],
                                                 'ArcGIS ' + node['arcgis']['version'],
                                                 'DataPipelinesServer', 'Setup.exe')
    data_pipelines_server['install_dir'] = ::File.join(ENV['ProgramW6432'], 'ArcGIS\\DataPipelines').gsub('/', '\\')
    data_pipelines_server['install_subdir'] = ''

    if node['arcgis']['data_pipelines_server']['install_dir'].nil?
      data_pipelines_server_install_dir = data_pipelines_server['install_dir']
    else
      data_pipelines_server_install_dir = node['arcgis']['data_pipelines_server']['install_dir']
    end

    data_pipelines_server['authorization_tool'] = ::File.join(data_pipelines_server_install_dir,
      'tools\\SoftwareAuthorization\\SoftwareAuthorization.exe').gsub('/', '\\')
    data_pipelines_server['keycodes'] = ::File.join(ENV['ProgramW6432'],
      "ESRI\\License#{node['arcgis']['data_pipelines_server']['authorization_file_version']}\\sysgen\\keycodes").gsub('/', '\\')

    data_pipelines_server['directories_root'] = 'C:\\arcgisdatapipelinesserver\\directories'
    data_pipelines_server['config_store_connection_string'] = 'C:\\arcgisdatapipelinesserver\\config-store'
    data_pipelines_server['log_dir'] = 'C:\\arcgisdatapipelinesserver\\logs'

    case node['arcgis']['version']
    when '12.2'
      data_pipelines_server['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                                           'ArcGIS_Data_Pipelines_Server_Windows_122_202776.exe').gsub('/', '\\')
      data_pipelines_server['product_code'] = '{3DF24A17-1E43-483A-B093-B3807E0990D1}'
    when '12.1'
      data_pipelines_server['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                                           'ArcGIS_Data_Pipelines_Server_Windows_121_200171.exe').gsub('/', '\\')
      data_pipelines_server['product_code'] = '{47592468-38F3-4920-A2E1-C60B898933EF}'
    else
      Chef::Log.warn 'Unsupported ArcGIS Data Pipelines Server version'
    end
  else # node['platform'] == 'linux'
    data_pipelines_server['setup'] = ::File.join(node['arcgis']['repository']['setups'],
                                                 node['arcgis']['version'],
                                                 'DataPipelinesServer_Linux', 'Setup')
    data_pipelines_server['install_dir'] = "/home/#{node['arcgis']['run_as_user']}"
    data_pipelines_server['install_subdir'] = node['arcgis']['data_pipelines_server']['install_dir'].end_with?('/arcgis') ?
                                              'datapipelines' : 'arcgis/datapipelines'

    if node['arcgis']['data_pipelines_server']['install_dir'].nil?
      data_pipelines_server_install_dir = data_pipelines_server['install_dir']
    else
      data_pipelines_server_install_dir = node['arcgis']['data_pipelines_server']['install_dir']
    end

    if node['arcgis']['data_pipelines_server']['install_subdir'].nil?
      data_pipelines_server_install_subdir = data_pipelines_server['install_subdir']
    else
      data_pipelines_server_install_subdir = node['arcgis']['data_pipelines_server']['install_subdir']
    end

    data_pipelines_server['authorization_tool'] = ::File.join(data_pipelines_server_install_dir,
                                                              data_pipelines_server_install_subdir,
                                                             '/tools/authorizeSoftware')

    data_pipelines_server['directories_root'] = ::File.join(data_pipelines_server_install_dir,
                                                            data_pipelines_server_install_subdir,
                                                            'usr', 'directories')

    data_pipelines_server['config_store_connection_string'] = ::File.join(data_pipelines_server_install_dir,
                                                                          data_pipelines_server_install_subdir,
                                                                          'usr', 'config-store')

    data_pipelines_server['log_dir'] = ::File.join(data_pipelines_server_install_dir,
                                                   data_pipelines_server_install_subdir,
                                                   'usr', 'logs')

    case node['arcgis']['version']
    when '12.2'
      data_pipelines_server['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                                           'ArcGIS_Data_Pipelines_Server_Linux_122_202883.tar.gz')
    when '12.1'
      data_pipelines_server['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                                           'ArcGIS_Data_Pipelines_Server_Linux_121_200213.tar.gz')
    else
      Chef::Log.warn 'Unsupported ArcGIS Data Pipelines Server version'
    end
  end
end
