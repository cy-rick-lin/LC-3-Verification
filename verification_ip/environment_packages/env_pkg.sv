package env_pkg;
    import uvm_pkg::*;
    import decode_in_pkg::*;
    import decode_out_pkg::*;
    import predictor_pkg::*;
    `include "uvm_macros.svh"

    `include "../interface_packages/decode_in_pkg/src/decode_in_typedef.svh"
    `include "predictor_pkg/src/decode_model.svh"
    `include "src/decode_predictor.svh"
    `include "src/decode_scoreboard.svh"
    `include "src/decode_env_configuration.svh"
    `include "src/decode_environment.svh"
endpackage
