#
# Cookbook Name:: arcgis-py3-libraries
# Recipe:: uninstall_coordinate_systems_data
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

if node['platform'] == 'windows'
  node['arcgis']['coordinate_systems_data']['all_product_codes'].each do |product_code|
    if Utils.product_installed?(product_code)
      arcgis_py3_libraries_coordinate_systems_data "Uninstall ArcGIS Coordinate Systems Data #{product_code}" do
        product_code product_code
        action :uninstall
      end
    end
  end 
else
  node['arcgis']['coordinate_systems_data']['all_versions'].each do |version|
    if EsriProperties.product_installed?(node['arcgis']['run_as_user'], node['hostname'], version,
                                         :CoordinateSystemsData)
      arcgis_py3_libraries_coordinate_systems_data "Uninstall ArcGIS Coordinate Systems Data #{version}" do
        install_dir node['arcgis']['coordinate_systems_data']['install_dir']
        run_as_user node['arcgis']['run_as_user']
        action :uninstall
      end
    end
  end
end
