---
layout: default
title: "arcgis-reality-server template"
category: templates
item: arcgis-reality-server
version: "12.2"
latest: true
---

# arcgis-reality-server Deployment Template

The template contains Chef Zero JSON files with sample recipes and attributes for different ArcGIS Reality Server machine roles.

## System Requirements

Consult the ArcGIS Reality Server 12.2 system requirements documentation for the required/recommended hardware specification.

### Recommended Chef Client versions

* Chef Client 18, or
* Cinc Client 18

### Recommended ArcGIS Chef Cookbooks versions

* 5.5.0

### Supported Platforms

* Windows
  * Windows Server 2019 Standard and Datacenter
  * Windows Server 2022 Standard and Datacenter
  * Windows Server 2025 Standard and Datacenter  
* Linux
  * Ubuntu Server 22.04 LTS
  * Ubuntu Server 24.04 LTS
  * Red Hat Enterprise Linux Server 8
  * Red Hat Enterprise Linux Server 9
  * SUSE Linux Enterprise Server 15
  * Oracle Linux 9
  * Rocky Linux 9
  * AlmaLinux 9

For Linux deployments, enable running sudo without password for the user running the Chef client.

### Required ArcGIS Software Repository Content

The following ArcGIS setup archives must be available in the ArcGIS software repository directory:

Windows

* ArcGIS_Server_Windows_122_202688.exe
* ArcGIS_Server_Windows_122_202688.exe.001
* ArcGIS_Reality_Server_Runtime_Windows_122_202791.exe

Linux

* ArcGIS_Server_Linux_122_202806.tar.gz
* ArcGIS_Reality_Server_Runtime_Linux_122_202889.tar.gz

> The ArcGIS software repository directory is specified by the arcgis.repository.archives attribute. By default, it is set to local directory C:\Software\Archives on Windows and /opt/software/archives on Linux. However, it is recommended to create an ArcGIS software repository located on a separate file server that is accessible from all the machines in the deployment for the user account used to run the Chef client.

> Ensure that the directory specified by the arcgis.repository.setups attribute has enough space for setups extracted from the setup archives.

## Initial Deployment Workflow

The following is the recommended initial deployment workflow for the template machine roles:

1. Install the recommended version of [Chef Client](https://docs.chef.io/chef_install_script/) or [Cinc Client](https://cinc.sh/start/client/).
2. Download and extract [ArcGIS Chef cookbooks](https://github.com/Esri/arcgis-cookbook/releases) into the Chef workspace directory.
3. Update the required attributes within the template JSON files.
4. Run the Chef client on the machines as administrator/superuser using the JSON files specific to the machine roles (one machine can be used in multiple roles).

> For additional customization options, see the list of supported attributes described in the arcgis-reality cookbook README file.

### File Server Machine

Configure the file server machine by running the following command:

```shell
chef-client -z -j reality-fileserver.json
```

### First ArcGIS Reality Server Machine

Install and configure the first ArcGIS Reality Server machine by running the following command:

```shell
chef-client -z -j reality-server.json
```

Register a file server or an EGDB server as a raster store with ArcGIS Reality Server.

To register a file server as a raster store, use the reality-server-raster-store.json file.

```shell
chef-client -z -j reality-server-raster-store.json
```

To register a cloud native object store such as Amazon S3 bucket as managed object store and a file geodatabase (FGDB) server for mosaic dataset as raster store, use reality-server-cloud-fgdb-raster-store.json file.

```shell
chef-client -z -j reality-server-cloud-fgdb-raster-store.json
```

To register a cloud native object store such as Amazon S3 bucket as managed object store and an enterprise GeoDatabase (EGDB) server for mosaic dataset as raster store, register the enterprise GeoDatabase with the ArcGIS Reality Server (see arcgis-egdb template) and then use the reality-server-cloud-egdb-raster-store.json file to register the raster store.

```shell
chef-client -z -j reality-server-cloud-egdb-raster-store.json
```

To federate ArcGIS Reality Server with Portal for ArcGIS and enable Reality Server function, run the following:

```shell
chef-client -z -j reality-server-federation.json
```

### Additional ArcGIS Reality Server Machines

Install and configure ArcGIS Reality Server on additional machines by running the following command:

```shell
chef-client -z -j reality-server-node.json
```

### ArcGIS Web Adaptor Machines

If ArcGIS Web Adaptor is required, use arcgis-webadaptor deployment template to install and configure it before federating ArcGIS Reality Server with Portal for ArcGIS.

## Install ArcGIS Reality Server Runtime Patches and Updates

To install software patches and updates after the initial installation or upgrade of ArcGIS Reality Server Runtime, download ArcGIS Reality Server Runtime patches from the global ArcGIS software repository into a local patches folder:

```shell
chef-client -z -j reality-server-patches.json
```

Check the list of patches specified by the arcgis.reality_server.patches attribute in the reality-server-patches-apply.json file, and apply the patches:

```shell
chef-client -z -j reality-server-patches-apply.json
```
  
## Machine Roles

The JSON files included in the template provide recipes for the deployment machine roles and the most important attributes used by the recipes.  

### reality-server-cloud-egdb-raster-store

The role configures a cloud native object store such as an Amazon S3 bucket with ArcGIS Reality Server as a managed object store and an enterprise GeoDatabase as a raster store. In this configuration, the analysis output is stored in the cloud raster store, and the mosaic dataset is stored in the enterprise GeoDatabase raster store.

Required attribute changes:

* arcgis.server.url - Specify ArcGIS Server URL.
* arcgis.server.admin_username - Specify primary ArcGIS Server site administrator account user name
* arcgis.server.admin_password - Specify primary ArcGIS Server site administrator account password
* arcgis.server.data_items[0].info.connectionString - Specify the connection string to the cloud object store
* arcgis.server.data_items[0].info.objectStore - Specify `<containerName>/<folderName>` of the cloud object store
* arcgis.server.data_items[2].info.connectionString - Replace `<EGDB data item path>` in the connection string with the data item path of the registered enterprise GeoDatabase

### reality-server-cloud-fgdb-raster-store

The role configures a cloud native object store such as an Amazon S3 bucket with ArcGIS Reality Server as a managed object store and a file share as a raster store. In this configuration, the analysis output is stored in the cloud raster store, and the mosaic dataset is stored in the file share raster store.

Required attribute changes:

* arcgis.server.url - Specify ArcGIS Server URL.
* arcgis.server.admin_username - Specify primary ArcGIS Server site administrator account user name
* arcgis.server.admin_password - Specify primary ArcGIS Server site administrator account password
* arcgis.server.data_items[0].info.connectionString - Specify the connection string to the file share raster store
* arcgis.server.data_items[0].info.objectStore - Specify `<containerName>/<folderName>` of the cloud object store

### reality-server-federation

Federates ArcGIS Reality Server with Portal for ArcGIS and enables the Reality Server function.

Required attribute changes:

* arcgis.server.admin_username - Specify ArcGIS Server primary site administrator account user name.
* arcgis.server.admin_password - Specify ArcGIS Server primary site administrator account password.
* arcgis.server.private_url - Specify ArcGIS Server private URL that will be used as the admin URL during federation.
* arcgis.server.web_context_url - Specify ArcGIS Server Web Context URL that will be used as the services URL during federation.
* arcgis.portal.admin_username - Specify Portal for ArcGIS administrator user name.
* arcgis.portal.admin_password - Specify Portal for ArcGIS administrator password.
* arcgis.portal.private_url - Specify Portal for ArcGIS private URL.

### reality-server-files

The role downloads ArcGIS Server and ArcGIS Reality Server Runtime setup archives from [downloads.arcgis.com](https://downloads.arcgis.com) to the local ArcGIS software repository specified by the arcgis.repository.local_archives attribute.

If the arcgis.repository.shared attribute is set to `true`, then a network share is created for the local software repository.

Required attribute changes:

* arcgis.repository.server.username - ArcGIS Online user name
* arcgis.repository.server.password - ArcGIS Online user password

### reality-server-fileserver

Configures file shares for the ArcGIS Reality Server configuration store and server directories.

Required attribute changes:

* arcgis.run_as_password - (Windows only) password of 'arcgis' Windows user account

### reality-server-install

Installs ArcGIS Reality Server Runtime without configuring it.

Required attribute changes:

* arcgis.run_as_password - (Windows only) password of 'arcgis' Windows user account.

### reality-server-node

Installs ArcGIS Reality Server Runtime on the machine, authorizes the software, and joins the machine to an existing site.

Required attribute changes:

* arcgis.run_as_password - (Windows only) password of 'arcgis' Windows user account
* arcgis.server.admin_username - Specify ArcGIS Server primary site administrator account user name.
* arcgis.server.admin_password - Specify ArcGIS Server primary site administrator account password.
* arcgis.server.authorization_file - Specify path to the ArcGIS Server role software authorization file.
* arcgis.server.primary_server_url - Specify URL of the ArcGIS Server site to join.
* arcgis.reality_server.authorization_file - Specify path to the ArcGIS Reality Server role software authorization file.

### reality-server-patches-apply

Applies ArcGIS Reality Server Runtime patches.

### reality-server-patches

Downloads ArcGIS Reality Server Runtime patches from the global ArcGIS software repository into a local patch folder.

### reality-server-raster-store

Registers a raster store with ArcGIS Reality Server.

Required attribute changes:

* arcgis.server.url - Specify ArcGIS Server URL.
* arcgis.server.admin_username - Specify primary site administrator account user name.
* arcgis.server.admin_password - Specify primary site administrator account password.

### reality-server-s3files

The role downloads ArcGIS Server and ArcGIS Reality Server Runtime setup archives from the S3 bucket specified by the arcgis.repository.server.s3bucket attribute to the local ArcGIS software repository.

The following attributes are required unless the machine is an AWS EC2 instance with a configured IAM Role:

* arcgis.repository.server.aws_access_key - AWS account access key id
* arcgis.repository.server.aws_secret_access_key - AWS account secret access key

### reality-server

Installs and configures ArcGIS Reality Server Runtime.

Required attribute changes:

* arcgis.run_as_password - (Windows only) password of 'arcgis' Windows user account.
* arcgis.server.admin_username - Specify primary site administrator account user name.
* arcgis.server.admin_password - Specify primary site administrator account password.
* arcgis.server.authorization_file - Specify path to the ArcGIS Server software authorization file.
* arcgis.server.directories_root - Replace 'FILESERVER' with the file server machine hostname or static IP address.
* arcgis.server.config_store_connection_string - Replace 'FILESERVER' with the file server machine hostname or static IP address.
* arcgis.reality_server.authorization_file - Specify path to the ArcGIS Reality Server role software authorization file.
* arcgis.server.system_properties.WebContextURL - Specify the ArcGIS Reality Server web context URL.
