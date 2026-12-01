---
layout: default
title: "arcgis-data-pipelines cookbook"
category: cookbooks
item: arcgis-data-pipelines
version: 5.5.0
latest: true
---

# arcgis-data-pipelines cookbook

This cookbook installs and configures ArcGIS Data Pipelines Server.

## Supported ArcGIS Data Pipelines Server versions

* 12.1
* 12.2

## Supported ArcGIS software

* ArcGIS Data Pipelines Server

## Platforms

* Microsoft Windows Server 2016 Standard and Datacenter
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

* `node['arcgis']['data_pipelines_server']['url']` = The ArcGIS Data Pipelines Server URL. Default URL is `https://<FQDN of the machine>:14443/arcgis`.
* `node['arcgis']['data_pipelines_server']['wa_name']` = Name of the ArcGIS Web Adaptor used for the ArcGIS Data Pipelines Server site. Default name is `datapipelines`.
* `node['arcgis']['data_pipelines_server']['wa_url']` = The URL of the Web Adaptor used for the ArcGIS Data Pipelines Server site. Default URL is `https://<FQDN of the machine>/<Data Pipelines Server Web Adaptor name>`.
* `node['arcgis']['data_pipelines_server']['domain_name']` = The ArcGIS Data Pipelines Server site domain name. Default domain is FQDN of the machine.
* `node['arcgis']['data_pipelines_server']['private_url']` = Private URL of the ArcGIS Data Pipelines Server site. Default URL is `https://<FQDN of the machine>:14443/arcgis`.
* `node['arcgis']['data_pipelines_server']['web_context_url']` = Web Context URL of the ArcGIS Data Pipelines Server site. Default URL is `https://<FQDN of the machine>/<Data Pipelines Server Web Adaptor name>`.
* `node['arcgis']['data_pipelines_server']['authorization_file']` = The ArcGIS Data Pipelines Server authorization file path.
* `node['arcgis']['data_pipelines_server']['authorization_file_version']` = The ArcGIS Data Pipelines Server authorization file version. Default value is `node['arcgis']['server']['authorization_file_version']`.
* `node['arcgis']['data_pipelines_server']['authorization_options']` = Additional ArcGIS Data Pipelines Server software authorization command line options. Default options are `''`.
* `node['arcgis']['data_pipelines_server']['install_dir']` = The ArcGIS Data Pipelines Server installation directory. By default, ArcGIS Data Pipelines Server is installed to `%ProgramW6432%\ArcGIS\DataPipelines` on Windows machines and to `/home/arcgis` on Linux machines.
* `node['arcgis']['data_pipelines_server']['directories_root']` = The root ArcGIS Data Pipelines Server site's server directory location. The default value is `C:\arcgisdatapipelinesserver\directories` on Windows and `/<ArcGIS Data Pipelines Server install directory>/arcgisdatapipelinesserver/usr/directories` on Linux.
* `node['arcgis']['data_pipelines_server']['config_store_type']` = The ArcGIS Data Pipelines Server configuration store type `<FILESYSTEM|AMAZON|AZURE>`. Default value is `FILESYSTEM`.
* `node['arcgis']['data_pipelines_server']['config_store_connection_string']` = The configuration store location for the ArcGIS Data Pipelines Server site. By default, the configuration store is created in the local directory `C:\arcgisdatapipelinesserver\config-store` on Windows and `/<install directory>/usr/config-store` on Linux.
* `node['arcgis']['data_pipelines_server']['config_store_class_name']` = The ArcGIS Data Pipelines Server configuration store persistence class name. Default value is `com.esri.arcgis.carbon.persistence.impl.filesystem.FSConfigPersistence`.
* `node['arcgis']['data_pipelines_server']['log_level']` = ArcGIS Data Pipelines Server log level. Default value is `WARNING`.
* `node['arcgis']['data_pipelines_server']['log_dir']` = ArcGIS Data Pipelines Server log directory. Default value is `C:\arcgisdatapipelinesserver\logs` on Windows and `/<install directory>/usr/logs` on Linux.
* `node['arcgis']['data_pipelines_server']['max_log_file_age']` = ArcGIS Data Pipelines Server maximum log file age. Default value is `90`.
* `node['arcgis']['data_pipelines_server']['setup_archive']` = Path to the ArcGIS Data Pipelines Server setup archive. Default value depends on `node['arcgis']['version']` attribute value.
* `node['arcgis']['data_pipelines_server']['setup']` = The location of the ArcGIS Data Pipelines Server setup executable. Default location is `%USERPROFILE%\Documents\ArcGIS12.2\DataPipelinesServer\Setup.exe` on Windows and `/opt/arcgis/12.2/DataPipelinesServer_Linux/Setup` on Linux.
* `node['arcgis']['data_pipelines_server']['configure_autostart']` = If set to true, on Linux the Data Pipelines Server is configured to start with the operating system. Default value is `true`.
* `node['arcgis']['data_pipelines_server']['admin_username']` = Primary ArcGIS Data Pipelines Server administrator user name. Default user name is `siteadmin`.
* `node['arcgis']['data_pipelines_server']['admin_password']` = Primary ArcGIS Data Pipelines Server administrator password. Default value is `nil`.
* `node['arcgis']['data_pipelines_server']['primary_server_url']` = The URL of the existing ArcGIS Data Pipelines Server site to join, in the format `https://datapipelineserver.domain.com:14443/arcgis`. Default URL `nil`.
* `node['arcgis']['data_pipelines_server']['install_system_requirements']` = Enable system-level configuration for ArcGIS Data Pipelines Server. Default value is `true`.
* `node['arcgis']['data_pipelines_server']['ports']` = Ports to open for ArcGIS Data Pipelines Server in the Windows firewall. Default is `14443`.
* `node['arcgis']['data_pipelines_server']['system_properties']` = ArcGIS Data Pipelines Server system properties. Default value is `{}`.
* `node['arcgis']['data_pipelines_server']['hostname']` = Host name or IP address of the ArcGIS Data Pipelines Server machine. Default value is  `''`.
* `node['arcgis']['data_pipelines_server']['patches]` = File names of ArcGIS Data Pipelines Server patches to install. Default value is `[]`.
* `node['arcgis']['data_pipelines_server']['keystore_file']` = Path to PKSC12 keystore file (.pfx) with SSL certificate for ArcGIS Data Pipelines Server. Default value is `nil`.
* `node['arcgis']['data_pipelines_server']['keystore_password']` = Keystore file password for ArcGIS Data Pipelines Server. Default value is `nil`.
* `node['arcgis']['data_pipelines_server']['cert_alias']` = SSL certificate alias for ArcGIS Data Pipelines Server. Default alias is composed of these values: `node['arcgis']['data_pipelines_server']['domain_name']`.
* `node['arcgis']['data_pipelines_server']['root_cert']` = ArcGIS Data Pipelines Server root CA certificate PEM file path. Default value is `''`.
* `node['arcgis']['data_pipelines_server']['root_cert_alias']` = ArcGIS Data Pipelines Server root CA certificate alias. Default value is `''`.

## Recipes

### default

Calls arcgis-data-pipelines::server recipe.

### federation

Federates ArcGIS Data Pipelines Server with Portal for ArcGIS and enables the Data Pipelines Server role.

Attributes used by the recipe:

```JSON
{
    "arcgis": {
        "portal": {
            "private_url": "https://portal.domain.com:7443/arcgis",
            "admin_username": "admin",
            "admin_password": "<password>",
            "root_cert": "",
            "root_cert_alias": ""
        },
        "data_pipelines_server": {
            "web_context_url": "https://domain.com/pipeline",
            "private_url": "https://domain.com/pipeline",
            "admin_username": "siteadmin",
            "admin_password": "<password>"
        }
    },
    "run_list": [
        "recipe[arcgis-data-pipelines::federation]"
    ]
}
```

### install_server

Installs ArcGIS Data Pipelines Server.

Attributes used by the recipe:

```JSON
{
    "arcgis": {
        "version": "12.2",
        "run_as_user": "arcgis",
        "data_pipelines_server": {
            "setup_archive": "/opt/software/esri/ArcGIS_Data_Pipelines_Server_Linux_122_202883.tar.gz",
            "authorization_file": "/opt/software/esri/datapipelineserver.prvc",
            "install_dir": "/home/arcgis",
            "directories_root": "/home/arcgis/arcgisdatapipelinesserver/usr/directories",
            "config_store_connection_string": "/home/arcgis/arcgisdatapipelinesserver/usr/config-store",
            "configure_autostart": true,
            "install_system_requirements": true
        }
    },
    "run_list": [
        "recipe[arcgis-data-pipelines::install_server]"
    ]
}
```

### install_server_wa

Installs ArcGIS Web Adaptor for ArcGIS Data Pipelines Server.

Attributes used by the recipe:

```JSON
{
    "arcgis": {
        "version": "12.2",
        "run_as_user": "arcgis",
        "web_server": {
            "webapp_dir": "/opt/tomcat_arcgis/webapps"
        },
        "web_adaptor": {
            "install_dir": "/",
            "setup_archive": "/opt/software/esri/ArcGIS_Web_Adaptor_Java_Linux_122_202881.tar.gz"
        },
        "data_pipelines_server": {
            "wa_name": "pipeline"
        }
    },
    "run_list": [
        "recipe[arcgis-data-pipelines::install_server_wa]"
    ]
}
```

### install_patches

Installs patches for ArcGIS Data Pipelines Server. The recipe installs patches from the patches folder specified by the arcgis.data_pipelines_server.patches attribute. The patch names may contain a wildcard '\*'. For example, "ArcGIS-120-\*.msp" specifies all .msp patches that start with "ArcGIS-120-".

Attributes used by the recipe:

```JSON
{
  "arcgis" : {
    "repository" : {
      "patches" : "%USERPROFILE%\\Software\\Esri\\patches"
    },
    "data_pipelines_server": {
      "patches": ["patch1.msp", "patch2.msp"]
    }
  },
  "run_list": [
    "recipe[arcgis-data-pipelines::install_patches]"
  ]
}
```

### server

Installs and configures ArcGIS Data Pipelines Server.

Attributes used by the recipe:

```JSON
{
    "arcgis": {
        "version": "12.2",
        "run_as_user": "arcgis",
        "data_pipelines_server": {
            "setup_archive": "/opt/software/esri/ArcGIS_Data_Pipelines_Server_Linux_122_202883.tar.gz",
            "authorization_file": "/opt/software/esri/pipelineserver.prvc",
            "admin_username": "siteadmin",
            "admin_password": "<password>",
            "install_dir": "/home/arcgis",
            "directories_root": "/home/arcgis/arcgisdatapipelinesserver/usr/directories",
            "config_store_connection_string": "/home/arcgis/arcgisdatapipelinesserver/usr/config-store",
            "config_store_type": "FILESYSTEM",
            "configure_autostart": true,
            "install_system_requirements": true,
            "log_dir": "/home/arcgis/arcgisdatapipelinesserver/usr/logs",
            "log_level": "WARNING",
            "max_log_file_age": "90",
            "system_properties": { }
        }
    },
    "run_list": [
        "recipe[arcgis-data-pipelines::server]"
    ]
}
```

### server_node

Joins additional machines to an ArcGIS Data Pipelines Server site.

Attributes used by the recipe:

```JSON
{
    "arcgis": {
        "version": "12.2",
        "run_as_user": "arcgis",
        "data_pipelines_server": {
            "setup_archive": "/opt/software/esri/ArcGIS_Data_Pipelines_Server_Linux_122_202883.tar.gz",
            "authorization_file": "/opt/software/esri/pipelineserver.prvc",
            "admin_username": "siteadmin",
            "admin_password": "<password>",
            "install_dir": "/home/arcgis",
            "primary_server_url": "https://primary:14443/arcgis",
            "configure_autostart": true,
            "install_system_requirements": true,
            "log_dir": "/home/arcgis/arcgisdatapipelinesserver/usr/logs"
        }
    },
    "run_list": [
        "recipe[arcgis-data-pipelines::server_node]"
    ]
}
```

### server_wa

Installs and configures ArcGIS Web Adaptor for ArcGIS Data Pipelines Server.

Attributes used by the recipe:

```JSON
{
    "arcgis": {
        "version": "12.2",
        "run_as_user": "arcgis",
        "web_server": {
            "webapp_dir": "/opt/tomcat_arcgis/webapps"
        },
        "web_adaptor": {
            "install_dir": "/",
            "setup_archive": "/opt/software/esri/ArcGIS_Web_Adaptor_Java_Linux_122_202881.tar.gz"
        },
        "data_pipelines_server": {
            "url": "https://hostname:14443/arcgis",
            "wa_name": "pipeline",
            "wa_url": "https://hostname/pipeline",
            "admin_username": "siteadmin",
            "admin_password": "<password>"
        }
    },
    "run_list": [
        "recipe[arcgis-data-pipelines::server_wa]"
    ]
}
```

### uninstall_server

Uninstalls ArcGIS Data Pipelines Server.

Attributes used by the recipe:

```JSON
{
    "arcgis": {
        "version": "12.2",
        "run_as_user": "arcgis",
        "data_pipelines_server": {
            "install_dir": "/home/arcgis"
        }
    },
    "run_list": [
        "recipe[arcgis-data-pipelines::uninstall_server]"
    ]
}
```

### uninstall_server_wa

Uninstalls ArcGIS Web Adaptor for ArcGIS Data Pipelines Server.

Attributes used by the recipe:

```JSON
{
    "arcgis": {
        "version": "12.2",
        "run_as_user": "arcgis",
        "web_server": {
            "webapp_dir": "/opt/tomcat_arcgis/webapps"
        },
        "web_adaptor": {
            "install_dir": "/"
        },
        "data_pipelines_server": {
            "wa_name": "pipeline"
        }
    },
    "run_list": [
        "recipe[arcgis-data-pipelines::uninstall_server_wa]"
    ]
}
```

### unregister_server_wa

Unregisters all ArcGIS Web Adaptors from ArcGIS Data Pipelines Server Site.

Attributes used by the recipe:

```JSON
{
  "arcgis": {
    "data_pipelines_server": {
      "url": "https://hostname:14443/arcgis",
      "admin_username": "siteadmin",
      "admin_password": "<password>"
    }
  },
  "run_list": [
    "recipe[arcgis-data-pipelines::unregister_server_wa]"
  ]
}
```
