---
layout: default
title: "arcgis-data-pipelines-server template"
category: templates
item: arcgis-data-pipelines-server
version: "12.1"
latest: false
---

# arcgis-data-pipelines-server Deployment Template

The template contains Chef Zero JSON files with sample recipes and attributes for different ArcGIS Data Pipelines Server machine roles.

## System Requirements

Consult the ArcGIS Data Pipelines Server 12.1 system requirements documentation for the required/recommended hardware specification.

### Recommended Chef Client Versions

* Chef Client 18, or
* Cinc Client 18

### Recommended ArcGIS Chef Cookbooks versions

* 5.5.0

### Supported Platforms

* Windows
  * Windows Server 2016 Standard and Datacenter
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

On Linux, enable running sudo without password for the user running the Chef client.

### Required ArcGIS Software Repository Content

The following ArcGIS setup archives must be available in the ArcGIS software repository directory for both initial deployments and upgrades:

Windows

* ArcGIS_Data_Pipelines_Server_Windows_121_200171.exe

Linux

* ArcGIS_Data_Pipelines_Server_Linux_121_200213.tar.gz

> The ArcGIS software repository directory is specified by the arcgis.repository.archives attribute. By default, it is set to local directory C:\Software\Archives on Windows and /opt/software/archives on Linux. However, it is recommended to create an ArcGIS software repository located on a separate file server that is accessible from all the machines in the deployment for the user account used to run the Chef client.

> Ensure that the directory specified by the arcgis.repository.setups attribute has enough space for setups extracted from the setup archives.

## Initial Deployment Workflow

The following is the recommended initial deployment workflow for the template machine roles:

1. Install the recommended version of [Chef Client](https://docs.chef.io/chef_install_script/) or [Cinc Client](https://cinc.sh/start/client/).
2. Download and extract [ArcGIS Chef cookbooks](https://github.com/Esri/arcgis-cookbook/releases) into the Chef workspace directory.
3. Update the required attributes within the template JSON files.
4. Run the Chef client on the machines as administrator/superuser using the JSON files specific to the machine roles (one machine can be used in multiple roles).

> For additional customization options, see the list of supported attributes described in the arcgis-data-pipelines cookbook README file.

### File Server Machine

```shell
chef-client -z -j data-pipelines-server-fileserver.json
```

### First ArcGIS Data Pipelines Server Machine

```shell
chef-client -z -j data-pipelines-server.json
```

### Additional ArcGIS Data Pipelines Server Machines

```shell
chef-client -z -j data-pipelines-server-node.json
```

After all the Data Pipelines Server machines are configured, federate ArcGIS Data Pipelines Server with Portal for ArcGIS.

```
chef-client -z -j data-pipelines-server-federation.json
```

### ArcGIS Web Adaptor Machine

If ArcGIS Web Adaptor is required, use the arcgis-webadaptor deployment template to install and configure it.

## Install ArcGIS Data Pipelines Server Patches and Updates

To install software patches and updates after the initial installation or upgrade of ArcGIS Data Pipelines Server, download ArcGIS Data Pipelines Server patches from the global ArcGIS software repository into a local patches folder:

```shell
chef-client -z -j data-pipelines-server-patches.json
```

Check the list of patches specified by the arcgis.data_pipelines_server.patches attribute in the data-pipelines-server-patches-apply.json file, and apply the patches:

```shell
chef-client -z -j data-pipelines-server-patches-apply.json
```

## Upgrade Workflow

> It's not recommended to use the templates to upgrade if the sites were not initially deployed using the templates.

To upgrade an ArcGIS Data Pipelines Server site deployed using the arcgis-data-pipelines-server deployment template to the 12.1 version, you will need:

* ArcGIS Data Pipelines Server 12.1 setup archive,
* ArcGIS Web Adaptor 12.1 setup archive, if Web Adaptors were installed in the initial deployment,
* ArcGIS Data Pipelines Server 12.1 software authorization file,
* The original JSON files used for the initial deployment or the last upgrade.

### General Upgrade Notes

Upgrading an ArcGIS Data Pipelines Server deployment may take several hours. During that time, the deployment will be unavailable to the users.

Before you upgrade, it's recommended that you make backups of your deployment. To prevent operating system updates during the upgrade process, it's recommended to install all the recommended/required OS updates before upgrading ArcGIS Data Pipelines Server.

The attributes defined in the upgrade JSON files must match the actual deployment configuration. To make upgrade JSON files, update the 12.1 template JSON files by copying the attribute values from the JSON files used for the initial deployment or the last upgrade.

> In some cases, the difference between the original and the new deployment template JSON files will be only in the value of the arcgis.version attribute. In those cases, the easiest way to make the upgrade JSON files is to change the arcgis.version attribute values to the new version. But the new deployment templates might change recipes in the run_list, add new attributes, and introduce other significant changes. To keep the upgrade JSON files in sync with the new deployment templates version, it's recommended to update the new deployment templates instead of the original JSON files.

The copy_attributes.rb tool can be used to copy attribute values from one JSON file to another. The tool copies only attibutes present in the destination template JSON file. The tool is located in the templates/tools directory in the ArcGIS cookbooks archive. To run copy_attributes.rb, use the chef-apply command that comes with the Chef/Cinc Client.

```shell
chef-apply ./templates/tools/copy_attributes.rb <source JSON file path> <destination template JSON file path>
```

After running the tool, update the destination JSON file attributes that are specific to the new JSON file template and attributes specific to the new ArcGIS Data Pipelines Server version, such as software authorization files.

On each deployment machine, before upgrading the ArcGIS software, upgrade the configuration management subsystem components:

1. Back up the original JSON files used for the initial deployment or the last upgrade into a local directory.
2. Upgrade [Chef Client](https://docs.chef.io/chef_install_script/) or [Cinc Client](https://cinc.sh/start/client/) to the recommended version.
3. Empty the Chef/Cinc workspace directory.
4. Download and extract the recommended version of [ArcGIS Chef cookbooks](https://github.com/Esri/arcgis-cookbook/releases) into the Chef/Cinc workspace directory.

## Machine Roles

The JSON files included in the template provide recipes for the deployment machine roles and the most important attributes used by the recipes.  

### data-pipelines-server-fileserver

Installs NFS and configures shares for the ArcGIS Data Pipelines Server configuration store and server directories.

Required attribute changes:

* arcgis.run_as_password - (Windows only) password of 'arcgis' Windows user account

### data-pipelines-server-install

Installs ArcGIS Data Pipelines Server without authorizing or configuring it.

Required attribute changes:

* arcgis.run_as_password - (Windows only) password of 'arcgis' Windows user account

### data-pipelines-server-patches

Downloads ArcGIS Data Pipelines Server patches from the global ArcGIS software repository into a local patch folder.

### data-pipelines-server-patches-apply

Applies ArcGIS Data Pipelines Server patches.

### data-pipelines-server

Installs ArcGIS Data Pipelines Server, authorizes the software, and creates a site.

Required attribute changes:

* arcgis.run_as_password - (Windows only) password of 'arcgis' Windows user account.
* arcgis.data_pipelines_server.admin_username - Specify primary site administrator account user name.
* arcgis.data_pipelines_server.admin_password - Specify primary site administrator account password.
* arcgis.data_pipelines_server.authorization_file - Specify path to the ArcGIS Data Pipelines Server role software authorization file.
* arcgis.data_pipelines_server.directories_root - Replace 'FILESERVER' with the file server machine hostname or static IP address.
* arcgis.data_pipelines_server.config_store_connection_string - Replace 'FILESERVER' with the file server machine hostname or static IP address.

### data-pipelines-server-node

Installs ArcGIS Data Pipelines Server, authorizes the software, and joins the machine to the existing site.

Required attribute changes:

* arcgis.run_as_password - (Windows only) password of 'arcgis' Windows user account.
* arcgis.data_pipelines_server.admin_username - Specify primary site administrator account user name.
* arcgis.data_pipelines_server.admin_password - Specify primary site administrator account password.
* arcgis.data_pipelines_server.authorization_file - Specify path to the ArcGIS Data Pipelines Server role software authorization file.
* arcgis.data_pipelines_server.primary_server_url - Specify URL of the ArcGIS Data Pipelines Server site to join.

### data-pipelines-server-unregister-machine

* Unregisters the machine from the ArcGIS Data Pipelines Server site.

### data-pipelines-server-federation

* Federates ArcGIS Data Pipelines Server with Portal for ArcGIS and enables the DataPipelinesServer role.

Required attribute changes:

* arcgis.data_pipelines_server.admin_username - Specify ArcGIS Server primary site administrator account user name.
* arcgis.data_pipelines_server.admin_password- Specify ArcGIS Server primary site administrator account password.
* arcgis.data_pipelines_server.private_url - Specify ArcGIS Server private URL that will be used as the admin URL during federation.
* arcgis.data_pipelines_server.web_context_url - Specify ArcGIS Server Web Context URL that will be used as the services URL during federation.
* arcgis.portal.admin_username - Specify Portal for ArcGIS administrator user name.
* arcgis.portal.admin_password - Specify Portal for ArcGIS administrator password.
* arcgis.portal.private_url - Specify Portal for ArcGIS private URL.

### data-pipelines-server-files

The role downloads ArcGIS Data Pipelines Server setup archives from https://downloads.arcgis.com to the local ArcGIS software repository specified by the arcgis.repository.local_archives attribute.

If the arcgis.repository.shared attribute is set to `true`, then a network share is created for the local software repository.

Required attribute changes:

* arcgis.repository.server.username - ArcGIS Online user name
* arcgis.repository.server.password - ArcGIS Online user password

### data-pipelines-server-s3files

The role downloads ArcGIS Data Pipelines Server setups archives from the S3 bucket specified by the arcgis.repository.server.s3bucket attribute to the local ArcGIS software repository.

The following attributes are required unless the machine is an AWS EC2 instance with a configured IAM Role:

* arcgis.repository.server.aws_access_key - AWS account access key id
* arcgis.repository.server.aws_secret_access_key - AWS account secret access key
