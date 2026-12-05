(* Generated n3_d entity test. *)

open Voxgig_struct
open Sdk_types
open Sdk_helpers
open Testutil

let () =
  test "n3_d.entity_instance" (fun () ->
      let client = Sdk_client.test () in
      let ent = Sdk_client.n3_d client Noval in
      check_str "name" ent.e_name "n3_d")
