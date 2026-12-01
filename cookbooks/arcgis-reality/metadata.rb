name             'arcgis-reality'
maintainer       'Esri'
maintainer_email 'contracts@esri.com'
license          'Apache-2.0'
description      'Installs/Configures ArcGIS Reality Server'
long_description 'Installs/Configures ArcGIS Reality Server'
version          '5.5.0'
chef_version     '>= 15.3', '< 19'

depends          'arcgis-enterprise', '~> 5.5'
depends          'arcgis-repository', '~> 5.5'
supports         'windows'
supports         'ubuntu'
supports         'redhat'
supports         'centos'
supports         'oracle'
supports         'suse'

recipe           'arcgis-reality::default', 'Installs and authorizes ArcGIS Reality Server Runtime'
recipe           'arcgis-reality::federation', 'Federates ArcGIS Reality Server and enables Reality Server function'
recipe           'arcgis-reality::install_patches', 'Installs patches for ArcGIS Reality Server Runtime'
recipe           'arcgis-reality::install_server_runtime', 'Installs ArcGIS Reality Server Runtime'
recipe           'arcgis-reality::server_runtime', 'Installs and authorizes ArcGIS Reality Server Runtime'
recipe           'arcgis-reality::uninstall_server_runtime', 'Uninstalls ArcGIS Reality Server Runtime'

issues_url 'https://github.com/Esri/arcgis-cookbook/issues' if respond_to?(:issues_url)
source_url 'https://github.com/Esri/arcgis-cookbook' if respond_to?(:source_url)
