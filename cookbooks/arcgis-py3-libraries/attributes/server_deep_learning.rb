#
# Cookbook Name:: arcgis-py3-libraries
# Attributes:: server_deep_learning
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

default['arcgis']['server_deep_learning_libraries'].tap do |deep_learning|
  deep_learning['all_versions'] = ['12.2', '12.1']
  
  case node['platform']
  when 'windows'
    deep_learning['setup'] = ::File.join(node['arcgis']['repository']['setups'],
                                         'ArcGIS ' + node['arcgis']['version'],
                                         'DeepLearning',
                                         'Setup.exe').gsub('/', '\\')
    case node['arcgis']['version']
    when '12.2'
      deep_learning['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
          'ArcGIS_Server_Deep_Learning_Libraries_Windows_122_202822.zip').gsub('/', '\\')
      deep_learning['product_code'] = '{5F6CAC9B-66AC-4402-93EE-E9FE87711346}'
    when '12.1'
      deep_learning['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
          'ArcGIS_Server_Deep_Learning_Libraries_Windows_121_200183.zip').gsub('/', '\\')
      deep_learning['product_code'] = '{9C7AD796-8FB7-4F31-B4C3-CCD53D2D8761}'
    else
      Chef::Log.warn 'Unsupported ArcGIS version'
    end

    # Used to uninstall Deep Learning Libraries for ArcGIS Server without specifying the ArcGIS version.
    deep_learning['all_product_codes'] = [
      '{083ECE08-70A5-4DDA-9598-AF01C6F51408}',
      '{9C7AD796-8FB7-4F31-B4C3-CCD53D2D8761}'
    ]
  else # node['platform'] == 'linux'
    deep_learning['setup'] = ::File.join(node['arcgis']['repository']['setups'],
                                         node['arcgis']['version'],
                                         'DeepLearning',
                                         'DeepLearning-Setup.sh')
    
    case node['arcgis']['version']
    when '12.2'
      deep_learning['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
          'ArcGIS_Server_Deep_Learning_Libraries_Linux_122_202894.tar.gz')
    when '12.1'
      deep_learning['setup_archive'] = ::File.join(node['arcgis']['repository']['archives'],
          'ArcGIS_Server_Deep_Learning_Libraries_Linux_121_200219.tar.gz')
    else
      Chef::Log.warn 'Unsupported ArcGIS version'
    end
  end
end
