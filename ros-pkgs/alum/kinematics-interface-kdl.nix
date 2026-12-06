{
  lib,
  buildRosPackage,
  fetchFromGitHub,

  # nativeBuildInputs
  ament-cmake,
  eigen3-cmake-module,

  # buildInputs
  backward-ros,
  eigen,
  kdl-parser,
  kinematics-interface,
  pluginlib,
  realtime-tools,
  ros2-control-cmake,
  tf2-eigen-kdl,

  # propagatedBuildInputs

  # checkInputs
  ament-cmake-gmock,

  # nativeCheckInputs
  writableTmpDirAsHomeHook,
}:
buildRosPackage rec {
  pname = "ros-alum-kinematics-interface-kdl";
  version = "1.7.2";

  src = fetchFromGitHub {
    owner = "ros-controls";
    repo = "kinematics_interface";
    tag = version;
    hash = "sha256-K5Vmv+lsareGtPGNRHXwNdodTNb12PJo9MmsnfY2lKo=";
  };
  sourceRoot = "source/kinematics_interface_kdl";

  __structuredAttrs = true;
  strictDeps = true;

  buildType = "ament_cmake";

  nativeBuildInputs = [
    ament-cmake
    eigen3-cmake-module
  ];
  buildInputs = [
    ament-cmake
    backward-ros
    eigen
    eigen3-cmake-module
    kdl-parser
    kinematics-interface
    pluginlib
    realtime-tools
    ros2-control-cmake
    tf2-eigen-kdl
  ];
  propagatedBuildInputs = [
    backward-ros
    eigen
    kdl-parser
    kinematics-interface
    pluginlib
    realtime-tools
    tf2-eigen-kdl
  ];
  checkInputs = [
    ament-cmake-gmock
  ];
  nativeCheckInputs = [
    writableTmpDirAsHomeHook
  ];

  doCheck = true;

  meta = {
    description = "KDL implementation of ros2_control kinematics interface";
    license = with lib.licenses; [ asl20 ];
    homepage = "https://github.com/ros-controls/kinematics_interface";
    platforms = lib.platforms.linux;
    maintainers = [ lib.maintainers.nim65s ];
  };
}
