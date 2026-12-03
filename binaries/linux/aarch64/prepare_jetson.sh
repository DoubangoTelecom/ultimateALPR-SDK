#!/bin/bash 2> nul

get_jetpack_version_1 () {
	local version=`apt-cache show nvidia-jetpack | grep -oP "Version:\s*\d+" | grep -oP "\d+" | head -n1`
	echo $version
}

get_jetpack_version_2 () {
	local release=`cat /etc/nv_tegra_release | grep -oP "R\d+" | grep -oP "\d+"`
	if [ "$release" -ge "38" ]; then
		echo "7"
	elif [ "$release" -ge "36" ]; then
		echo "6"
	elif [ "$release" -ge "34" ]; then
		echo "5"
	elif [ "$release" -ge "21" ]; then
		echo "4"
	else
		echo "R$release"
	fi
}

jetpack_version=$(get_jetpack_version_1)
echo "Jetpack version using method #1: [$jetpack_version]"
if [ -z $jetpack_version ]; then
   echo "Version [$jetpack_version] not a number (empty), trying a second method..." >&2
   jetpack_version=$(get_jetpack_version_2)
   echo "Jetpack version using method #2: $jetpack_version"
fi

# Create symlink on the plugin
if [ "$jetpack_version" -eq "4" ]; then
   echo "Preparing for Jetpack 4.6.6..."
   ln -nsf libplugin_dl_trt466.so libplugin_dl_trt.so
elif [ "$jetpack_version" -eq "5" ]; then 
   echo "Preparing for Jetpack 5.1.6..."
   ln -nsf libplugin_dl_trt516.so libplugin_dl_trt.so
elif [ "$jetpack_version" -eq "6" ]; then 
   echo "Preparing for Jetpack 6.2.0..."
   ln -nsf libplugin_dl_trt620.so libplugin_dl_trt.so
elif [ "$jetpack_version" -eq "7" ]; then 
   echo "Preparing for Jetpack 7.2.0..."
   ln -nsf libplugin_dl_trt720.so libplugin_dl_trt.so
else
   echo "Jetson version not supported: $jetpack_version"
   exit 0
fi

# Gnerate the plans
sudo chmod +x ./trt_optimizer && LD_LIBRARY_PATH=.:$LD_LIBRARY_PATH ./trt_optimizer --assets ../../../assets

