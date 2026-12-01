#
# Cookbook Name:: arcgis-data-pipelines
# Recipe:: uninstall_server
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

arcgis_data_pipelines_server 'Uninstall ArcGIS Data Pipelines Server' do
    install_dir node['arcgis']['data_pipelines_server']['install_dir']
    run_as_user node['arcgis']['run_as_user']
    if node['platform'] == 'windows'
        product_code node['arcgis']['data_pipelines_server']['product_code']
        only_if { Utils.product_installed?(node['arcgis']['data_pipelines_server']['product_code']) }
    else
        only_if { EsriProperties.product_installed?(node['arcgis']['run_as_user'],
                                                    node['hostname'],
                                                    node['arcgis']['version'],
                                                    :ArcGISDataPipelinesServer) }
    end
    action :uninstall
end
