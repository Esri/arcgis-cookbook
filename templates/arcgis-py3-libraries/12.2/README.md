---
layout: default
title: "arcgis-py3-libraries template"
category: templates
item: arcgis-py3-libraries
version: "12.2"
latest: true
---

# arcgis-py3-libraries Deployment Template

The template contains Chef Zero JSON files with sample recipes and attributes for different ArcGIS Python 3 libraries and supplementary data.

## System Requirements

Consult the ArcGIS Python 3 libraries for ArcGIS Enterprise 12.2 system requirements documentation for the required/recommended hardware specification.

### Recommended Chef Client Versions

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

* ArcGIS_Server_Deep_Learning_Libraries_Windows_122_202822.zip
* ArcGIS_Coordinate_Systems_Data_Windows_122_202532.exe
* ArcGIS_Raster_Data_Windows_122_202533.exe

Linux

* ArcGIS_Coordinate_Systems_Data_Linux_122_202896.tar.gz
* ArcGIS_Raster_Data_Linux_122_202897.tar.gz
* ArcGIS_Server_Deep_Learning_Libraries_Linux_122_202894.tar.gz

> The ArcGIS software repository directory is specified by the arcgis.repository.archives attribute. By default, it is set to local directory C:\Software\Archives on Windows and /opt/software/archives on Linux. However, it is recommended to create an ArcGIS software repository located on a separate file server that is accessible from all the machines in the deployment for the user account used to run the Chef client.

> Ensure that the directory specified by the arcgis.repository.setups attribute has enough space for setups extracted from the setup archives.

## Initial Deployment Workflow

The following is the recommended initial deployment workflow for the template machine roles:

1. Install the recommended version of [Chef Client](https://docs.chef.io/chef_install_script/) or [Cinc Client](https://cinc.sh/start/client/).
2. Download and extract [ArcGIS Chef cookbooks](https://github.com/Esri/arcgis-cookbook/releases) into the Chef workspace directory.
3. Update the required attributes within the template JSON files.
4. Run the Chef client on the machines as administrator/superuser using the JSON files specific to the machine roles (one machine can be used in multiple roles).

> For additional customization options, see the list of supported attributes described in arcgis-py3-libraries cookbook README file.

### Deep Learning Libraries for ArcGIS Server

ArcGIS Server Server deployment can optionally be extended with Deep Learning Libraries for ArcGIS Server. To install the libraries, run the following on all ArcGIS Server machines after the initial deployment:

```shell
chef-client -z -j server-deep-learning-libraries-files.json
chef-client -z -j server-deep-learning-libraries-install.json
```

### ArcGIS Coordinate Systems Data

ArcGIS Server deployment can optionally be extended with supplementary coordinate system files. To install ArcGIS Coordinate Systems Data, run the following on all ArcGIS Server machines after the initial deployment:

```shell
chef-client -z -j coordinate-systems-data-files.json
chef-client -z -j coordinate-systems-data-install.json
```

### ArcGIS Raster Data

ArcGIS Server deployment can optionally be extended with supplementary raster data files. To install ArcGIS Raster Data, run the following on all ArcGIS Server machines after the initial deployment:

```shell
chef-client -z -j raster-data-files.json
chef-client -z -j raster-data-install.json
```

## Machine Roles

The JSON files included in the template provide recipes for the deployment machine roles and the most important attributes used by the recipes.  

### server-deep-learning-libraries-files

The role downloads Deep Learning Libraries for ArcGIS Server installer from [GitHub](https://github.com/esri/deep-learning-frameworks) to the local ArcGIS software repository specified by the arcgis.repository.local_archives attribute.

### server-deep-learning-libraries-install

Installs Deep Learning Libraries for ArcGIS Server.

Required attribute changes:

* arcgis.run_as_password - (Windows only) password of 'arcgis' Windows user account

### server-deep-learning-libraries-s3files

The role downloads Deep Learning Libraries for ArcGIS Server installer from the S3 bucket specified by the arcgis.repository.server.s3bucket attribute to the local ArcGIS software repository.

The following attributes are required unless the machine is an AWS EC2 instance with a configured IAM Role:

* arcgis.repository.server.aws_access_key - AWS account access key id
* arcgis.repository.server.aws_secret_access_key - AWS account secret access key

### server-deep-learning-libraries-uninstall
  
Uninstalls Deep Learning Libraries for ArcGIS Server.

### coordinate-systems-data-files

The role downloads ArcGIS Coordinate Systems Data installer from "My Esri" to the local ArcGIS software repository specified by the arcgis.repository.local_archives attribute.

Required attribute changes:

* arcgis.repository.server.username - ArcGIS Online user name
* arcgis.repository.server.password - ArcGIS Online user password

### coordinate-systems-data-install

Installs ArcGIS Coordinate Systems Data.

Required attribute changes:

* arcgis.run_as_password - (Windows only) password of 'arcgis' Windows user account

### coordinate-systems-data-s3files

The role downloads ArcGIS Coordinate Systems Data installer from the S3 bucket specified by the arcgis.repository.server.s3bucket attribute to the local ArcGIS software repository.

The following attributes are required unless the machine is an AWS EC2 instance with a configured IAM Role:

* arcgis.repository.server.aws_access_key - AWS account access key id
* arcgis.repository.server.aws_secret_access_key - AWS account secret access key

### coordinate-systems-data-uninstall

Uninstalls ArcGIS Coordinate Systems Data.

### raster-data-files

The role downloads ArcGIS Raster Data installer from "My Esri" to the local ArcGIS software repository specified by the arcgis.repository.local_archives attribute.

Required attribute changes:

* arcgis.repository.server.username - ArcGIS Online user name
* arcgis.repository.server.password - ArcGIS Online user password

### raster-data-install

Installs ArcGIS Raster Data.

Required attribute changes:

* arcgis.run_as_password - (Windows only) password of 'arcgis' Windows user account

### raster-data-s3files

The role downloads ArcGIS Raster Data installer from the S3 bucket specified by the arcgis.repository.server.s3bucket attribute to the local ArcGIS software repository.

The following attributes are required unless the machine is an AWS EC2 instance with a configured IAM Role:

* arcgis.repository.server.aws_access_key - AWS account access key id
* arcgis.repository.server.aws_secret_access_key - AWS account secret access key

### raster-data-uninstall

Uninstalls ArcGIS Raster Data.
