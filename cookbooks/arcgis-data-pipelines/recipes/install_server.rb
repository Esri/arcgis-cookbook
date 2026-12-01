#
# Cookbook Name:: arcgis-data-pipelines
# Recipe:: install_server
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
  arcgis_data_pipelines_server 'Update ArcGIS Data Pipelines Server service logon account' do
    install_dir node['arcgis']['data_pipelines_server']['install_dir']
    run_as_user node['arcgis']['run_as_user']
    run_as_password node['arcgis']['run_as_password']
    not_if { node['arcgis']['run_as_msa'] }
    only_if { Utils.product_installed?(node['arcgis']['data_pipelines_server']['product_code']) }
    action :update_account
  end
end

arcgis_data_pipelines_server "Install System Requirements:#{recipe_name}" do
  action :system
  only_if { node['arcgis']['data_pipelines_server']['install_system_requirements'] }
end

arcgis_data_pipelines_server 'Unpack ArcGIS Data Pipelines Server Setup' do
  setup_archive node['arcgis']['data_pipelines_server']['setup_archive']
  setups_repo node['arcgis']['repository']['setups']
  run_as_user node['arcgis']['run_as_user']
  only_if { ::File.exist?(node['arcgis']['data_pipelines_server']['setup_archive']) &&
            !::File.exist?(node['arcgis']['data_pipelines_server']['setup']) }
  if node['platform'] == 'windows'
    not_if { Utils.product_installed?(node['arcgis']['data_pipelines_server']['product_code']) }
  else
    not_if { EsriProperties.product_installed?(node['arcgis']['run_as_user'],
                                               node['hostname'],
                                               node['arcgis']['version'],
                                               :ArcGISDataPipelinesServer) }
  end
  action :unpack
end

arcgis_data_pipelines_server 'Setup ArcGIS Data Pipelines Server' do
  setup node['arcgis']['data_pipelines_server']['setup']
  install_dir node['arcgis']['data_pipelines_server']['install_dir']
  run_as_user node['arcgis']['run_as_user']
  run_as_password node['arcgis']['run_as_password']
  run_as_msa node['arcgis']['run_as_msa']
  if node['platform'] == 'windows'
    not_if { Utils.product_installed?(node['arcgis']['data_pipelines_server']['product_code']) }
  else
    not_if { EsriProperties.product_installed?(node['arcgis']['run_as_user'],
                                               node['hostname'],
                                               node['arcgis']['version'],
                                               :ArcGISDataPipelinesServer) }
  end
  action :install
end

arcgis_data_pipelines_server 'Configure agspipelines service' do
  install_dir node['arcgis']['data_pipelines_server']['install_dir']
  only_if { node['arcgis']['data_pipelines_server']['configure_autostart'] }
  action :configure_autostart
end

arcgis_data_pipelines_server 'Start ArcGIS Data Pipelines Server' do
  install_dir node['arcgis']['data_pipelines_server']['install_dir']
  action :start
end
