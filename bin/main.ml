(* Trivial cohttp-eio server. The body string includes a [version] tag so we
   can curl and visually confirm which build is running. Bump [version] in a
   new commit and watch seed swap the running child. *)

let version = "v3"

let handler _conn req _body =
  let path = Http.Request.resource req in
  let body =
    Fmt.str "hello-seed %s\nmethod=%s path=%s\n"
      version (Http.Method.to_string (Http.Request.meth req)) path
  in
  Cohttp_eio.Server.respond_string ~status:`OK ~body ()

let parse_port argv =
  let rec loop = function
    | "--port" :: p :: _ -> int_of_string p
    | _ :: rest -> loop rest
    | [] -> 8080
  in
  loop (Array.to_list argv)

let () =
  Logs.set_reporter (Logs_fmt.reporter ());
  Logs.set_level (Some Logs.Info);
  let port = parse_port Sys.argv in
  Logs.app (fun m -> m "hello-seed %s listening on http://localhost:%d" version port);
  Eio_main.run @@ fun env ->
  Eio.Switch.run @@ fun sw ->
  let socket =
    Eio.Net.listen env#net ~sw ~backlog:16 ~reuse_addr:true
      (`Tcp (Eio.Net.Ipaddr.V4.loopback, port))
  in
  let server = Cohttp_eio.Server.make ~callback:handler () in
  Cohttp_eio.Server.run socket server
    ~on_error:(fun ex -> Logs.warn (fun m -> m "%a" Eio.Exn.pp ex))
