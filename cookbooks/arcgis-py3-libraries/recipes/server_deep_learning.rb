#
# Cookbook Name:: arcgis-py3-libraries
# Recipe:: server_deep_learning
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

arcgis_py3_libraries_server_deep_learning 'Extract Deep Learning Libraries installer' do
  setup_archive node['arcgis']['server_deep_learning_libraries']['setup_archive']
  setups_repo node['arcgis']['repository']['setups']
  only_if { ::File.exist?(node['arcgis']['server_deep_learning_libraries']['setup_archive']) &&
            !::File.exist?(node['arcgis']['server_deep_learning_libraries']['setup']) }
  if node['platform'] == 'windows'
    not_if { Utils.product_installed?(node['arcgis']['server_deep_learning_libraries']['product_code']) }
  else
    not_if { EsriProperties.product_installed?(node['arcgis']['run_as_user'],
                                               node['hostname'],
                                               node['arcgis']['version'],
                                               :ArcGISServer_DeepLearning) }
  end  
  action :unpack
end

arcgis_py3_libraries_server_deep_learning 'Run Deep Learning Libraries installer' do
  install_dir node['arcgis']['server']['install_dir']
  setup node['arcgis']['server_deep_learning_libraries']['setup']
  run_as_user node['arcgis']['run_as_user']
  if node['platform'] == 'windows'
    not_if { Utils.product_installed?(node['arcgis']['server_deep_learning_libraries']['product_code']) }
  else
    not_if { EsriProperties.product_installed?(node['arcgis']['run_as_user'],
                                               node['hostname'],
                                               node['arcgis']['version'],
                                               :ArcGISServer_DeepLearning) }
  end  
  action :install
end
