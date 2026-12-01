#
# Cookbook Name:: arcgis-py3-libraries
# Attributes:: raster_data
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

default['arcgis']['raster_data'].tap do |raster_data| 
  raster_data['all_versions'] = ['12.2', '12.1']
  
  case node['platform']
  when 'windows'
    raster_data['install_dir'] = ::File.join(ENV['ProgramFiles(x86)'], 'ArcGIS').gsub('/', '\\')
    raster_data['setup'] = ::File.join(node['arcgis']['repository']['setups'],
                                         'ArcGIS ' + node['arcgis']['version'],
                                         'RasterData',
                                         'Setup.exe').gsub('/', '\\')
    case node['arcgis']['version']
    when '12.2'
      raster_data['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
          'ArcGIS_Raster_Data_Windows_122_202533.exe').gsub('/', '\\')
      raster_data['product_code'] = '{871EA413-FFF5-4ADD-82EE-17451BB17D99}'
    when '12.1'
      raster_data['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
          'ArcGIS_Raster_Data_Windows_121_200095.exe').gsub('/', '\\')
      raster_data['product_code'] = '{39B4BD05-8981-45B2-8577-039C19499EA0}'
    else
      Chef::Log.warn 'Unsupported ArcGIS version'
    end

    # Used to uninstall ArcGIS Raster Data without specifying the ArcGIS version.
    raster_data['all_product_codes'] = [
      '{871EA413-FFF5-4ADD-82EE-17451BB17D99}', # Replace with actual product code for version 12.2
      '{39B4BD05-8981-45B2-8577-039C19499EA0}'
    ]
  else # node['platform'] == 'linux'
    raster_data['install_dir'] = '/'
    raster_data['install_subdir'] = 'arcgis/rasterdata'
    raster_data['setup'] = ::File.join(node['arcgis']['repository']['setups'],
                                       node['arcgis']['version'],
                                       'RasterData',
                                       'Setup')
    
    case node['arcgis']['version']
    when '12.2'
      raster_data['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
          'ArcGIS_Raster_Data_Linux_122_202897.tar.gz')
    when '12.1'
      raster_data['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
          'ArcGIS_Raster_Data_Linux_121_200221.tar.gz')
    else
      Chef::Log.warn 'Unsupported ArcGIS version'
    end
  end
end
