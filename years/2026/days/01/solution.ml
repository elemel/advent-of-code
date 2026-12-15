let () =
  let ids =
    In_channel.input_lines In_channel.stdin
    |> List.filter_map (fun line ->
         match String.trim line with
         | "" -> None
         | s -> Some (int_of_string s))
  in

  let counts = Hashtbl.create 64 in

  List.iter
    (fun id ->
      let prev = Hashtbl.find_opt counts id |> Option.value ~default:0 in
      Hashtbl.replace counts id (prev + 1))
    ids;

  let sorted_ids =
    Hashtbl.to_seq_keys counts
    |> List.of_seq
    |> List.sort (fun a b -> Int.compare (Hashtbl.find counts a) (Hashtbl.find counts b))
  in

  let take_3 = function
    | a :: b :: c :: _ -> (a, b, c)
    | _ -> failwith "Fewer than 3 unique IDs"
  in

  let (a, b, c) = take_3 sorted_ids in
  let (x, y, z) = take_3 (List.rev sorted_ids) in

  Printf.printf "%d\n" (x * y * z);
  Printf.printf "%d\n" (a * b * c)
