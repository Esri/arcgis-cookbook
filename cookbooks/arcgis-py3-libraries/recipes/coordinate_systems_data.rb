#
# Cookbook Name:: arcgis-py3-libraries
# Recipe:: coordinate_systems_data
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

arcgis_py3_libraries_coordinate_systems_data 'Extract Coordinate Systems Data installer' do
  setup_archive node['arcgis']['coordinate_systems_data']['setup_archive']
  setups_repo node['arcgis']['repository']['setups']
  only_if { ::File.exist?(node['arcgis']['coordinate_systems_data']['setup_archive']) &&
            !::File.exist?(node['arcgis']['coordinate_systems_data']['setup']) }
  if node['platform'] == 'windows'
    not_if { Utils.product_installed?(node['arcgis']['coordinate_systems_data']['product_code']) }
  else
    not_if { EsriProperties.product_installed?(node['arcgis']['run_as_user'],
                                               node['hostname'],
                                               node['arcgis']['version'],
                                               :CoordinateSystemsData) }
  end  
  action :unpack
end

arcgis_py3_libraries_coordinate_systems_data 'Run Coordinate Systems Data installer' do
  install_dir node['arcgis']['coordinate_systems_data']['install_dir']
  setup node['arcgis']['coordinate_systems_data']['setup']
  run_as_user node['arcgis']['run_as_user']
  if node['platform'] == 'windows'
    not_if { Utils.product_installed?(node['arcgis']['coordinate_systems_data']['product_code']) }
  else
    not_if { EsriProperties.product_installed?(node['arcgis']['run_as_user'],
                                               node['hostname'],
                                               node['arcgis']['version'],
                                               :CoordinateSystemsData) }
  end  
  action :install
end
