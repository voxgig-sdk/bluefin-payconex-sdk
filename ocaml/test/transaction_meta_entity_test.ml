(* Generated transaction_meta entity test. *)

open Voxgig_struct
open Sdk_types
open Sdk_helpers
open Testutil

let () =
  test "transaction_meta.entity_instance" (fun () ->
      let client = Sdk_client.test () in
      let ent = Sdk_client.transaction_meta client Noval in
      check_str "name" ent.e_name "transaction_meta")

let () =
  test "transaction_meta.validate" (fun () ->
      if Harness.has_feature "validate" then begin
        let client = Sdk_client.test_with Noval
            (jo [("feature", jo [("validate", jo [("active", Bool true)])])]) in
        let ent = Sdk_client.transaction_meta client Noval in
        let err = (try ignore (ent.e_create (jo [("account_id", Num 1.)]) Noval); None with e -> Some e) in
        check_str "validate refuses an invalid request"
          (match err with Some (Sdk_error_exc er) -> er.err_code | _ -> "<no SDK error>") "validate_failed"
      end)
