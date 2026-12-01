---
layout: default
title: "arcgis-reality cookbook"
category: cookbooks
item: arcgis-reality
version: 5.5.0
latest: true
---

# arcgis-reality cookbook

This cookbook installs and configures ArcGIS Reality Server.

## Supported ArcGIS Reality Server versions

* 12.2

## Supported ArcGIS software

* ArcGIS Reality Server Runtime

## Platforms

* Microsoft Windows Server 2019 Standard and Datacenter
* Microsoft Windows Server 2022 Standard and Datacenter
* Ubuntu Server 20.04 LTS
* Ubuntu Server 22.04 LTS
* Ubuntu Server 24.04 LTS
* Red Hat Enterprise Linux Server 8
* Red Hat Enterprise Linux Server 9
* SUSE Linux Enterprise Server 15
* Oracle Linux 8
* Oracle Linux 9
* Rocky Linux 8
* Rocky Linux 9
* AlmaLinux 9

## Dependencies

The following cookbooks are required:

* arcgis-enterprise
* arcgis-repository

## Attributes

* `node['arcgis']['reality_server']['setup_archive']` = Path to the ArcGIS Reality Server Runtime setup archive. Default value depends on the `node['arcgis']['version']` attribute value.
* `node['arcgis']['reality_server']['setup']` = The location of the ArcGIS Reality Server Runtime setup executable. Default location is `%USERPROFILE%\Documents\ArcGIS12.2\RealityServerRuntime\Setup.exe` on Windows and `/opt/arcgis/12.2/RealityServerRuntime/Setup.sh` on Linux.
* `node['arcgis']['reality_server']['authorization_file']` = ArcGIS Reality Server authorization file path. Default value is set to the value of `node['arcgis']['server']['authorization_file']`
* `node['arcgis']['reality_server']['authorization_file_version']` = ArcGIS Reality Server authorization file version. Default value is `node['arcgis']['server']['authorization_file_version']`.
* `node['arcgis']['reality_server']['authorization_options']` = Additional ArcGIS Reality Server software authorization command line options. Default options are `''`.
* `node['arcgis']['reality_server']['patches']` = File names of ArcGIS Reality Server Runtime patches to install. Default value is `[]`.

## Recipes

### default

Calls the arcgis-reality::server_runtime recipe.

### federation

Federates ArcGIS Reality Server with an ArcGIS Enterprise portal and enables the Reality Server function.

Attributes used by the recipe:

```JSON
{
    "arcgis": {
        "portal": {
            "private_url": "https://portal.domain.com:7443/arcgis",
            "admin_username": "admin",
            "admin_password": "changeit",
            "root_cert": "",
            "root_cert_alias": ""
        },
        "server": {
            "web_context_url": "https://domain.com/server",
            "private_url": "https://domain.com:6443/arcgis",
            "admin_username": "admin",
            "admin_password": "changeit",
            "is_hosting": false
        }
    },
    "run_list": [
        "recipe[arcgis-reality::federation]"
    ]
}
```

### install_server

Installs ArcGIS Reality Server Runtime.

Attributes used by the recipe:

```JSON
{
  "arcgis": {
    "version": "12.2",
    "run_as_user": "arcgis",
    "run_as_password": "<password>",
    "configure_windows_firewall": true,
    "repository": {
      "setups": "C:\\Software\\Setups"
    },
    "server": {
      "install_dir": "C:\\Program Files\\ArcGIS\\Server",
      "install_system_requirements": true
    },
    "reality_server": {
      "setup": "C:\\Software\\Setups\\ArcGIS12.2\\RealityServerRuntime\\Setup.exe"
    }
  },
  "run_list": [
    "recipe[arcgis-reality::install_server_runtime]"
  ]
}
```

### install_patches

Installs patches for ArcGIS Reality Server Runtime. The recipe installs patches from the patches folder specified by the `arcgis.reality_server.patches` attribute. The patch names may contain a wildcard '\*'. For example, "ArcGIS-1022-\*.msp" specifies all .msp patches that start with "ArcGIS-1022-".

Attributes used by the recipe:

```JSON
{
  "arcgis" : {
    "repository" : {
      "patches" : "%USERPROFILE%\\Software\\Esri\\patches"
    },
    "reality_server": {
      "patches": ["patch1.msp", "patch2.msp"]
    }
  },
  "run_list": [
    "recipe[arcgis-reality::install_patches]"
  ]
}
```

### server

Installs and authorizes ArcGIS Reality Server Runtime.

Attributes used by the recipe:

```JSON
{
  "arcgis": {
    "version": "12.2",
    "run_as_user": "arcgis",
    "run_as_password": "<password>",
    "configure_windows_firewall": true,
    "repository": {
      "setups": "C:\\Software\\Setups"
    },
    "server": {
      "install_dir": "C:\\Program Files\\ArcGIS\\Server",
      "install_system_requirements": true
    },
    "reality_server": {
      "setup": "C:\\Software\\Setups\\ArcGIS12.2\\RealityServerRuntime\\Setup.exe",
      "authorization_file": "C:\\Software\\AuthorizationFiles\\12.2\\reality_server.prvc",
      "authorization_file_version": "12.2"
    }
  },
  "run_list": [
    "recipe[arcgis-reality::server_runtime]"
  ]
}
```

### uninstall_server

Uninstalls ArcGIS Reality Server Runtime.

Attributes used by the recipe:

```JSON
{
  "arcgis": {
    "version": "12.2",
    "run_as_user": "arcgis",
    "server": {
      "install_dir": "C:\\Program Files\\ArcGIS\\Server"
    }
  },
  "run_list": [
    "recipe[arcgis-reality::uninstall_server_runtime]"
  ]
}
```
