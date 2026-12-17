{
  lib,

  pkgs,

  toPythonModule,
  pythonImportsCheckHook,

  buildStandalone ? true,

  crocoddyl,
  meshcat,
  mim-solvers,
  numdifftools,
  pyyaml,
  tkinter,
}:
toPythonModule (
  pkgs.colmpc.overrideAttrs (super: {
    pname = "py-${super.pname}";

    cmakeFlags = (super.cmakeFlags or [ ]) ++ [
      (lib.cmakeBool "BUILD_PYTHON_INTERFACE" true)
      (lib.cmakeBool "BUILD_STANDALONE_PYTHON_INTERFACE" buildStandalone)
    ];

    propagatedBuildInputs =
      (super.propagatedBuildInputs or [ ])
      ++ [
        crocoddyl
      ]
      ++ lib.optional buildStandalone pkgs.colmpc;

    nativeCheckInputs = (super.nativeCheckInputs or [ ]) ++ [
      pythonImportsCheckHook
    ];

    # the examples run as unit tests
    checkInputs = [
      meshcat
      mim-solvers
      numdifftools
      pyyaml
      tkinter
    ];

    pythonImportsCheck = [ "colmpc" ];
  })
)
