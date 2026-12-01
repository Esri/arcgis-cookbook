#
# Cookbook Name:: arcgis-reality
# Attributes:: server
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

default['arcgis']['reality_server'].tap do |reality_server|
  reality_server['authorization_file'] = node['arcgis']['server']['authorization_file']
  reality_server['authorization_file_version'] = node['arcgis']['server']['authorization_file_version']
  unless node['arcgis']['reality_server']['authorization_file'].nil?
    reality_server['cached_authorization_file'] = ::File.join(Chef::Config[:file_cache_path],
                                                             ::File.basename(node['arcgis']['reality_server']['authorization_file']))
  end
  reality_server['authorization_options'] = ''  

  reality_server['patches'] = []

  case node['platform']
  when 'windows'
    reality_server['setup'] = ::File.join(node['arcgis']['repository']['setups'],
                                          'ArcGIS ' + node['arcgis']['version'],
                                          'RealityServerRuntime', 'Setup.exe')

    case node['arcgis']['version']
    when '12.2'
      reality_server['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                                    'ArcGIS_Reality_Server_Runtime_Windows_122_202791.exe').gsub('/', '\\')
      reality_server['product_code'] = '{194BB795-ADF3-4873-9181-270004049C5D}'
      reality_server['patch_registry'] ='SOFTWARE\\ESRI\\realityserver\\Server\\12.2\\Updates'
    else
      Chef::Log.warn 'Unsupported ArcGIS Reality Server Runtime version'
    end
  else # node['platform'] == 'linux'
    reality_server['setup'] = ::File.join(node['arcgis']['repository']['setups'],
                                          node['arcgis']['version'],
                                          'RealityServerRuntime', 'ArcGISRealityServerRuntime-Setup.sh')

    case node['arcgis']['version']
    when '12.2'
      reality_server['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
                                                    'ArcGIS_Reality_Server_Runtime_Linux_122_202889.tar.gz')
    else
      Chef::Log.warn 'Unsupported ArcGIS Reality Server Runtime version'
    end

    if node['arcgis']['server']['install_dir'].nil?
      server_install_dir = default['arcgis']['server']['install_dir']
    else
      server_install_dir = node['arcgis']['server']['install_dir']
    end

    if node['arcgis']['server']['install_subdir'].nil?
      server_install_subdir = default['arcgis']['server']['install_subdir']
    else
      server_install_subdir = node['arcgis']['server']['install_subdir']
    end

    reality_server['patch_log'] = ::File.join(server_install_dir,
                                              server_install_subdir,
                                              'Reality',
                                              '.ESRI_RLT_PATCH_LOG')
  end
end
