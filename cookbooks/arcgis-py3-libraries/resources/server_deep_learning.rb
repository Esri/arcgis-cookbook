#
# Cookbook Name:: arcgis-py3-libraries
# Resource:: server_deep_learning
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

unified_mode true

actions :unpack, :install, :uninstall

attribute :setup_archive, kind_of: String
attribute :setups_repo, kind_of: String
attribute :setup, kind_of: String
attribute :product_code, kind_of: String
attribute :install_dir, :kind_of => String
attribute :run_as_user, :kind_of => String

def initialize(*args)
  super
  @action = :install
end

use_inline_resources if defined?(use_inline_resources)

action :unpack do
  setup_archive = @new_resource.setup_archive
  setups_repo = @new_resource.setups_repo
  if node['platform'] == 'windows'
    archive_file 'Extract Server Deep Learning Libraries installer' do
      path setup_archive
      destination ::File.join(setups_repo, 'ArcGIS ' + node['arcgis']['version'], 'DeepLearning')
      overwrite true
      action :extract
    end
  else
    archive_file 'Extract Server Deep Learning Libraries installer' do
      path setup_archive
      destination ::File.join(setups_repo, node['arcgis']['version'])
      overwrite true
      action :extract
    end
  end
end

action :install do
  unless ::File.exists?(@new_resource.setup)
    raise "File '#{@new_resource.setup}' not found."
  end

  if node['platform'] == 'windows'
    cmd = @new_resource.setup
    args = "/qn"

    cmd = Mixlib::ShellOut.new("\"#{cmd}\" #{args}", { :timeout => 3600 })
    cmd.run_command
    cmd.error!
  else
    install_dir = @new_resource.install_dir
    init_user_param_file = ::File.join(install_dir, node['arcgis']['server']['install_subdir'], 'usr', 'init_user_param.sh')
    cmd = @new_resource.setup
    run_as_user = @new_resource.run_as_user
    
    if node['arcgis']['run_as_superuser']
      cmd = Mixlib::ShellOut.new("su - #{run_as_user} -c \"#{cmd}\"", { :timeout => 3600 })
    else
      cmd = Mixlib::ShellOut.new("#{cmd}", { :user => run_as_user, :timeout => 3600 })
    end

    cmd.run_command
    cmd.error!

    # Uncomment and update the ARCGIS_CONDA_DEEPLEARNING variable in 
    # the <Server Install>/arcgis/server/usr/init_user_param.sh file.
    # The commented line is:
    # #export ARCGIS_CONDA_DEEPLEARNING=<path_to_server_install>/framework/runtime/deeplearning

    file init_user_param_file do
      content lazy { ::File.read(init_user_param_file)
        .gsub("#export ARCGIS_CONDA_DEEPLEARNING", "export ARCGIS_CONDA_DEEPLEARNING")
        .gsub("<path_to_server_install>", ::File.join(install_dir, node['arcgis']['server']['install_subdir']))}
      only_if { ::File.exist?(init_user_param_file) }
    end
  end
  
  new_resource.updated_by_last_action(true)
end

action :uninstall do
  if node['platform'] == 'windows'
    cmd = 'msiexec'
    args = "/qn /x #{@new_resource.product_code}"

    cmd = Mixlib::ShellOut.new("\"#{cmd}\" #{args}", {:timeout => 3600})
    cmd.run_command
    # Log  a warning if the exit code is 1641 (reboot required)
    if cmd.exitstatus == 1641
      Chef::Log.warn("Reboot required after uninstalling ArcGIS Deep Learning Libraries.")
    else
      cmd.error!
    end
  else
    install_subdir = ::File.join(@new_resource.install_dir,
                                 node['arcgis']['server']['install_subdir'])
    cmd = ::File.join(install_subdir, 'uninstall_DeepLearning.sh')
    args = '-s'
    run_as_user = @new_resource.run_as_user

    if node['arcgis']['run_as_superuser']
      cmd = Mixlib::ShellOut.new("su #{run_as_user} -c \"#{cmd} #{args}\"", { :timeout => 3600 })
    else
      cmd = Mixlib::ShellOut.new("#{cmd} #{args}", {:user => run_as_user, :timeout => 3600})
    end
    cmd.run_command
    cmd.error!
  end

  new_resource.updated_by_last_action(true)
end