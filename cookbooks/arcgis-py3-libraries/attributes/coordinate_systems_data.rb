#
# Cookbook Name:: arcgis-py3-libraries
# Attributes:: coordinate_systems_data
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

default['arcgis']['coordinate_systems_data'].tap do |coordinate_systems_data|
  coordinate_systems_data['all_versions'] = ['12.2', '12.1']
  
  case node['platform']
  when 'windows'
    coordinate_systems_data['install_dir'] = ::File.join(ENV['ProgramFiles(x86)'], 'ArcGIS').gsub('/', '\\')
    coordinate_systems_data['setup'] = ::File.join(node['arcgis']['repository']['setups'],
                                         'ArcGIS ' + node['arcgis']['version'],
                                         'CoordinateSystemsData',
                                         'Setup.exe').gsub('/', '\\')
    case node['arcgis']['version']
    when '12.2'
      coordinate_systems_data['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
          'ArcGIS_Coordinate_Systems_Data_Windows_122_202532.exe').gsub('/', '\\')
      coordinate_systems_data['product_code'] = '{002A6EA2-01B0-4D1B-928D-18573239ACBE}'
    when '12.1'
      coordinate_systems_data['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
          'ArcGIS_Coordinate_Systems_Data_Windows_121_200093.exe').gsub('/', '\\')
      coordinate_systems_data['product_code'] = '{530E6B47-61C8-4B76-BB52-BAD2102A5461}'
    else
      Chef::Log.warn 'Unsupported ArcGIS version'
    end

    # Used to uninstall ArcGIS Coordinate Systems Data without specifying the ArcGIS version.
    coordinate_systems_data['all_product_codes'] = [
      '{002A6EA2-01B0-4D1B-928D-18573239ACBE}',
      '{530E6B47-61C8-4B76-BB52-BAD2102A5461}'
    ]
  else # node['platform'] == 'linux'
    coordinate_systems_data['install_dir'] = '/'
    coordinate_systems_data['install_subdir'] = 'arcgis/coordinatesystemsdata'
    coordinate_systems_data['setup'] = ::File.join(node['arcgis']['repository']['setups'],
                                         node['arcgis']['version'],
                                         'CoordinateSystemsData',
                                         'Setup')
    
    case node['arcgis']['version']
    when '12.2'
      coordinate_systems_data['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
          'ArcGIS_Coordinate_Systems_Data_Linux_122_202896.tar.gz')
    when '12.1'
      coordinate_systems_data['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
          'ArcGIS_Coordinate_Systems_Data_Linux_121_200220.tar.gz')
    else
      Chef::Log.warn 'Unsupported ArcGIS version'
    end
  end
end
