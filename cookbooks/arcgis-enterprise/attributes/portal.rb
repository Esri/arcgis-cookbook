#
# Cookbook Name:: arcgis-enterprise
# Attributes:: portal
#
# Copyright 2022-2026 Esri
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

default['arcgis']['portal'].tap do |portal|

  if node['arcgis']['configure_cloud_settings']
    portal['preferredidentifier'] = 'ip'
  else
    portal['preferredidentifier'] = 'hostname'
  end

  portal['hostname'] = ''
  portal['hostidentifier'] = node['arcgis']['portal']['hostname']

  portal_wa_name = 'portal'
  portal['wa_name'] = portal_wa_name

  unless node['arcgis']['portal']['wa_name'].nil?
    portal_wa_name = node['arcgis']['portal']['wa_name']
  end

  if node['fqdn'].nil? || node['arcgis']['configure_cloud_settings']
    portal_domain_name = node['ipaddress']
    portal['domain_name'] = portal_domain_name
    portal['url'] = "https://#{node['ipaddress']}:7443/arcgis"
    portal['wa_url'] = "https://#{node['ipaddress']}/#{portal_wa_name}"
  else
    portal_domain_name = node['fqdn']
    portal['domain_name'] = portal_domain_name
    portal['url'] = "https://#{node['fqdn']}:7443/arcgis"
    portal['wa_url'] = "https://#{node['fqdn']}/#{portal_wa_name}"
  end

  unless node['arcgis']['portal']['domain_name'].nil?
    portal_domain_name = node['arcgis']['portal']['domain_name']
  end

  portal['private_url'] = "https://#{portal_domain_name}:7443/arcgis"
  portal['admin_username'] = 'admin'
  if ENV['ARCGIS_PORTAL_ADMIN_PASSWORD'].nil?
    portal['admin_password'] = nil
  else
    portal['admin_password'] = ENV['ARCGIS_PORTAL_ADMIN_PASSWORD']
  end
  portal['admin_email'] = nil
  portal['admin_full_name'] = 'Administrator'
  portal['admin_description'] = 'Initial account administrator'
  portal['security_question_index'] = 1
  portal['security_question_answer'] = nil
  portal['keystore_file'] = ''
  if ENV['ARCGIS_PORTAL_KEYSTORE_PASSWORD'].nil?
    portal['keystore_password'] = nil
  else
    portal['keystore_password'] = ENV['ARCGIS_PORTAL_KEYSTORE_PASSWORD']
  end
  portal['cert_alias'] = portal_domain_name
  portal['root_cert'] = ''
  portal['root_cert_alias'] = ''
  portal['import_certificate_chain'] = true
  portal['allssl'] = true
  portal['organization'] = {
    'allSSL' => node['arcgis']['portal']['allssl'],
    'access' => 'public'
  }
  portal['hsts_enabled'] = false
  portal['tomcat_java_opts'] = ''
  portal['configure_autostart'] = true
  portal['install_system_requirements'] = true

  portal['authorization_file_version'] = node['arcgis']['version']
  portal['user_license_type_id'] = ''

  portal['security']['user_store_config'] = {'type' => 'BUILTIN', 'properties' => {}}
  portal['security']['role_store_config'] = {'type' => 'BUILTIN', 'properties' => {}}
  portal['security']['config'] = nil
  portal['security']['policy'] = {}

  portal['log_level'] = 'WARNING'
  portal['max_log_file_age'] = 90

  portal['enable_debug'] = false

  portal['setup_archive'] = ''
  portal['product_code'] = ''
  portal['unpack_options'] = ''

  portal['system_properties'] = {}
  portal['ports'] = '5701,5702,5703,7080,7443,7005,7099,7120,7220,7654,7820,7830,7840,11211,50432'

  portal['living_atlas']['group_ids'] = ['81f4ed89c3c74086a99d168925ce609e', '6646cd89ff1849afa1b95ed670a298b8']

  portal['patches'] = []

  portal['webgisdr_properties'] = {}
  portal['webgisdr_timeout'] = 36000 # 10 hours

  portal['settings'] = {}
  portal['email_settings'] = nil
  portal['user_default_settings'] = nil
  
  case node['platform']
  when 'windows'
    portal['authorization_file'] = ''
    portal['setup'] = ::File.join(node['arcgis']['repository']['setups'],
                                  "ArcGIS #{node['arcgis']['version']}",
                                  'PortalForArcGIS', 'Setup.exe').gsub('/', '\\')
    portal['lp-setup'] = node['arcgis']['server']['setup']
    portal['install_dir'] = ::File.join(ENV['ProgramW6432'], 'ArcGIS\\Portal').gsub('/', '\\')
    portal['install_subdir'] = ''
    portal['data_dir'] = 'C:\\arcgisportal'
    portal['patch_registry'] ='SOFTWARE\\ESRI\\Portal for ArcGIS\\Updates'

    case node['arcgis']['version']
    when '12.2'
      portal['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                            'Portal_for_ArcGIS_Windows_122_202766.exe').gsub('/', '\\')
      portal['product_code'] = '{596CA60F-47FA-44CF-8859-5005A9753388}'
      portal['unpack_options'] = '/x'
    when '12.1'
      portal['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                            'Portal_for_ArcGIS_Windows_121_200161.exe').gsub('/', '\\')
      portal['product_code'] = '{B089C99B-8570-40E1-88C0-EF86CA36E536}'
      portal['unpack_options'] = '/x'
    when '12.0'
      portal['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                            'Portal_for_ArcGIS_Windows_120_197706.exe').gsub('/', '\\')
      portal['product_code'] = '{C898DDF9-D6BE-45DF-9A10-3263660BB39F}'
      portal['unpack_options'] = '/x'
    when '11.5'
      portal['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                            'Portal_for_ArcGIS_Windows_115_195367.exe').gsub('/', '\\')
      portal['product_code'] = '{366A0EAF-7974-4EA3-9A43-74D76FB77C47}'
      portal['unpack_options'] = '/x'
    when '11.4'
      portal['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                            'Portal_for_ArcGIS_Windows_114_192940.exe').gsub('/', '\\')
      portal['product_code'] = '{CFB543E4-7FB7-4F9D-BD1F-483347B142DF}'
      portal['unpack_options'] = '/x'
    when '11.3'
      portal['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                            'Portal_for_ArcGIS_Windows_113_189790.exe').gsub('/', '\\')
      portal['product_code'] = '{6B72E29F-B27F-452E-8FCF-C2CFB9417891}'
      portal['unpack_options'] = '/x'
    when '11.2'
      portal['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                            'Portal_for_ArcGIS_Windows_112_188250.exe').gsub('/', '\\')
      portal['product_code'] = '{F03C23C1-1F2C-42D0-85C4-38F49B710035}'
    when '11.1'
      portal['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                            'Portal_for_ArcGIS_Windows_111_185219.exe').gsub('/', '\\')
      portal['repair_tool'] = ::File.join(node['arcgis']['repository']['patches'],
                                          'ArcGIS-PFA-111-ValidationRepair.exe').gsub('/', '\\')
      portal['product_code'] = '{BED48866-C615-4790-AD87-01F114C1A999}'
    when '11.0'
      portal['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                            'Portal_for_ArcGIS_Windows_110_182885.exe').gsub('/', '\\')
      portal['product_code'] = '{EB809599-C650-486A-85C6-D37618754AE4}'
    when '10.9.1'
      portal['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                            'Portal_for_ArcGIS_Windows_1091_180052.exe').gsub('/', '\\')
      portal['repair_tool'] = ::File.join(node['arcgis']['repository']['patches'],
                                          'ArcGIS-PFA-1091-ValidationRepair-B.exe').gsub('/', '\\')
      portal['product_code'] = '{B5C5195E-2446-45F9-B49E-CC0E1C358E7C}'
    else
      Chef::Log.warn 'Unsupported Portal for ArcGIS version'
    end
  else # node['platform'] == 'linux'
    portal['install_dir'] = '/'
    portal['install_subdir'] = 'arcgis/portal'

    if node['arcgis']['portal']['install_dir'].nil?
      portal_install_dir = portal['install_dir']
    else
      portal_install_dir = node['arcgis']['portal']['install_dir']
    end

    if node['arcgis']['portal']['install_subdir'].nil?
      portal_install_subdir = portal['install_subdir']
    else
      portal_install_subdir = node['arcgis']['portal']['install_subdir']
    end

    portal['start_tool'] = ::File.join(portal_install_dir,
                                       portal_install_subdir,
                                       'startportal.sh')
    portal['stop_tool'] = ::File.join(portal_install_dir,
                                      portal_install_subdir,
                                      'stopportal.sh')
    portal['data_dir'] = ::File.join(portal_install_dir,
                                     portal_install_subdir,
                                     'usr/arcgisportal')
    portal['patch_log'] = ::File.join(portal_install_dir,
                                      portal_install_subdir,
                                      '.ESRI_P_PATCH_LOG')

    portal['authorization_file'] = ''
    portal['setup'] = ::File.join(node['arcgis']['repository']['setups'],
                                  node['arcgis']['version'],
                                  'PortalForArcGIS', 'Setup')
    portal['lp-setup'] = node['arcgis']['server']['setup']

    case node['arcgis']['version']
    when '12.2'
      portal['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                            'Portal_for_ArcGIS_Linux_122_202807.tar.gz')
    when '12.1'
      portal['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                            'Portal_for_ArcGIS_Linux_121_200206.tar.gz')
    when '12.0'
      portal['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                            'Portal_for_ArcGIS_Linux_120_197821.tar.gz')
    when '11.5'
      portal['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                            'Portal_for_ArcGIS_Linux_115_195451.tar.gz')
    when '11.4'
      portal['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                            'Portal_for_ArcGIS_Linux_114_192978.tar.gz')
    when '11.3'
      portal['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                            'Portal_for_ArcGIS_Linux_113_190316.tar.gz')
    when '11.2'
      portal['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                            'Portal_for_ArcGIS_Linux_112_188338.tar.gz')
    when '11.1'
      portal['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                            'Portal_for_ArcGIS_Linux_111_185303.tar.gz')
    when '11.0'
      portal['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                            'Portal_for_ArcGIS_Linux_110_182984.tar.gz')
    when '10.9.1'
      portal['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                            'Portal_for_ArcGIS_Linux_1091_180199.tar.gz')
    else
      Chef::Log.warn 'Unsupported Portal for ArcGIS version'
    end
  end

  if node['arcgis']['portal']['data_dir'].nil?
    portal['local_content_dir'] = ::File.join(portal['data_dir'], 'content')
    portal['log_dir'] = ::File.join(portal['data_dir'], 'logs')
  else
    portal['local_content_dir'] = ::File.join(node['arcgis']['portal']['data_dir'], 'content')
    portal['log_dir'] = ::File.join(node['arcgis']['portal']['data_dir'], 'logs')
  end

  if node['arcgis']['portal']['local_content_dir'].nil?
    portal['content_dir'] = portal['local_content_dir']
  else
    portal['content_dir'] = node['arcgis']['portal']['local_content_dir']
  end

  portal['content_store_type'] = 'fileStore'
  portal['content_store_provider'] = 'FileSystem'

  if node['arcgis']['portal']['content_dir'].nil?
    portal['content_store_connection_string'] = portal['content_dir']
  else
    portal['content_store_connection_string'] = node['arcgis']['portal']['content_dir']
  end

  portal['object_store'] = nil
  portal['upgrade_backup'] = true
  portal['upgrade_rollback'] = true
  portal['setup_options'] = ''
end
