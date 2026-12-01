---
layout: default
title: "arcgis-py3-libraries cookbook"
category: cookbooks
item: arcgis-py3-libraries
version: 0.1.0
latest: true
---

This cookbook installs python libraries and supplemental data for ArcGIS Enterprise.

## Supported ArcGIS Server versions

* 12.1
* 12.2

## Supported ArcGIS software

* Deep Learning Libraries for ArcGIS Server
* ArcGIS Coordinate Systems Data
* ArcGIS Raster Data

## Platforms

* Microsoft Windows Server
* Ubuntu
* Red Hat Enterprise Linux
* CentOS
* Oracle Linux
* SUSE Linux Enterprise Server
* Rocky Linux
* AlmaLinux

## Dependencies

The following cookbooks are required:

* arcgis-enterprise
* arcgis-repository

## Attributes

* `node['arcgis']['coordinate_systems_data']['install_dir']` = Path to the ArcGIS Coordinate Systems Data installation directory.
* `node['arcgis']['coordinate_systems_data']['product_code']` = Windows product code of ArcGIS Coordinate Systems Data used to detect existing installation.
* `node['arcgis']['coordinate_systems_data']['setup_archive']` = Path to the ArcGIS Coordinate Systems Data setup archive.
* `node['arcgis']['coordinate_systems_data']['setup']` = Path to the ArcGIS Coordinate Systems Data installer executable/script after unpack.
* `node['arcgis']['raster_data']['install_dir']` = Path to the ArcGIS Raster Data installation directory.
* `node['arcgis']['raster_data']['product_code']` = Windows product code of ArcGIS Raster Data used to detect existing installation.
* `node['arcgis']['raster_data']['setup_archive']` = Path to the ArcGIS Raster Data setup archive.
* `node['arcgis']['raster_data']['setup']` = Path to the ArcGIS Raster Data installer executable/script after unpack.
* `node['arcgis']['run_as_user']` = User account to own the libraries. Default value is `arcgis`.
* `node['arcgis']['server_deep_learning_libraries']['product_code']` = Windows product code of ArcGIS Deep Learning Libraries used to detect existing installation.
* `node['arcgis']['server_deep_learning_libraries']['setup_archive']` = Path to Deep Learning Libraries for ArcGIS Server setup archive.
* `node['arcgis']['server_deep_learning_libraries']['setup']` = Path to the installer executable/script of Deep Learning Libraries for ArcGIS Server after unpack.
* `node['arcgis']['server']['install_dir']` = ArcGIS Server installation directory. By default, `%ProgramW6432%\ArcGIS\Server` on Windows and `/` on Linux.
* `node['arcgis']['version']` = ArcGIS version. Default value is `12.2`.

Default values for `setup_archive`, `setup`, and `product_code` are set in `attributes/coordinate_systems_data.rb`, `attributes/raster_data.rb` and `attributes/server_deep_learning.rb` based on platform and ArcGIS version.

## Recipes

### coordinate_systems_data

Extracts and installs ArcGIS Coordinate Systems Data.

Attributes used by the recipe:

```JSON
{
  "arcgis": {
    "version": "12.2",
    "run_as_user": "arcgis",
    "repository": {
      "archives": "/opt/software/esri",
      "setups": "/opt/software/esri"
    },
    "coordinate_systems_data": {
      "install_dir": "/opt"
    }
  },
  "run_list": [
    "recipe[arcgis-py3-libraries::coordinate_systems_data]"
  ]
}
```

### raster_data

Extracts and installs ArcGIS Raster Data.

Attributes used by the recipe:

```JSON
{
  "arcgis": {
    "version": "12.2",
    "run_as_user": "arcgis",
    "repository": {
      "archives": "/opt/software/esri",
      "setups": "/opt/software/esri"
    },
    "raster_data": {
      "install_dir": "/opt"
    }
  },
  "run_list": [
    "recipe[arcgis-py3-libraries::raster_data]"
  ]
}
```

### server_deep_learning

Extracts and installs Deep Learning Libraries for ArcGIS Server.

Attributes used by the recipe:

```JSON
{
  "arcgis": {
    "version": "12.2",
    "run_as_user": "arcgis",
    "repository": {
      "archives": "/opt/software/esri",
      "setups": "/opt/software/esri"
    },
    "server": {
      "install_dir": "/opt"
    }
  },
  "run_list": [
    "recipe[arcgis-py3-libraries::server_deep_learning]"
  ]
}
```

### uninstall_coordinate_systems_data

Uninstalls ArcGIS Coordinate Systems Data.

Attributes used by the recipe:

```JSON
{
  "arcgis": {
    "version": "12.2",
    "run_as_user": "arcgis",
    "coordinate_systems_data": {
      "install_dir": "/opt"
    }
  },
  "run_list": [
    "recipe[arcgis-py3-libraries::uninstall_coordinate_systems_data]"
  ]
}
```

### uninstall_raster_data

Uninstalls ArcGIS Raster Data.

Attributes used by the recipe:

```JSON
{
  "arcgis": {
    "version": "12.2",
    "run_as_user": "arcgis",
    "raster_data": {
      "install_dir": "/opt"
    }
  },
  "run_list": [
    "recipe[arcgis-py3-libraries::uninstall_raster_data]"
  ]
}
```

### uninstall_server_deep_learning

Uninstalls Deep Learning Libraries for ArcGIS Server.

Attributes used by the recipe:

```JSON
{
  "arcgis": {
    "version": "12.2",
    "run_as_user": "arcgis",
    "server": {
      "install_dir": "/opt"
    }
  },
  "run_list": [
    "recipe[arcgis-py3-libraries::uninstall_server_deep_learning]"
  ]
}
```
