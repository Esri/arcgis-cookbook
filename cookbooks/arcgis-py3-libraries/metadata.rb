name             'arcgis-py3-libraries'
maintainer       'Esri'
maintainer_email 'contracts@esri.com'
license          'Apache-2.0'
description      'Installs Python libraries for ArcGIS Enterprise'
long_description 'Installs Python libraries for ArcGIS Enterprise'
version          '0.1.0'
chef_version     '>= 15.3', '< 19'

depends          'arcgis-enterprise', '~> 5.5'
depends          'arcgis-repository', '~> 5.5'

supports         'windows'
supports         'ubuntu'
supports         'redhat'
supports         'centos'
supports         'oracle'
supports         'suse'
supports         'rocky'
supports         'almalinux'

recipe 'arcgis-py3-libraries::coordinate_systems_data', 'Installs ArcGIS Coordinate Systems Data'
recipe 'arcgis-py3-libraries::raster_data', 'Installs ArcGIS Raster Data'
recipe 'arcgis-py3-libraries::server_deep_learning', 'Installs Deep Learning Libraries for ArcGIS Server'
recipe 'arcgis-py3-libraries::uninstall_coordinate_systems_data', 'Uninstalls ArcGIS Coordinate Systems Data'
recipe 'arcgis-py3-libraries::uninstall_raster_data', 'Uninstalls ArcGIS Raster Data'
recipe 'arcgis-py3-libraries::uninstall_server_deep_learning', 'Uninstalls Deep Learning Libraries for ArcGIS Server'

issues_url 'https://github.com/Esri/arcgis-cookbook/issues' if respond_to?(:issues_url)
source_url 'https://github.com/Esri/arcgis-cookbook' if respond_to?(:source_url)
