type operator =
  | Push of int
  | Mul of int
  | Div of int
  | Swap of char * char
  | Oct
  | Backspace
[@@deriving ord]

let op_action (op : operator) (time : int) : int =
  match op with
  | Push i -> (time * 10) + i
  | Mul i -> time * i
  | Div i -> time / i
  | Swap (i, j) ->
      string_of_int time
      |> String.map (function c -> if c = i then j else c)
      |> int_of_string
  | Oct -> Printf.sprintf "%o" time |> int_of_string
  | Backspace -> time / 10

module type BUTTONCOMBO = sig
  type t

  include Set.OrderedType with type t := t

  val zero : t
  val operate : t -> int
  val promote : t -> operator -> t option
end

module IntSet = Set.Make (Int)

(* Get all lists of operators up to length 3 that give a unique number *)
module UniqueCombos (B : BUTTONCOMBO) = struct
  module ButtonComboSet = Set.Make (B)

  let find (input_ops : operator list) : ButtonComboSet.t =
    let seen = ref ButtonComboSet.empty in
    let seen_results = ref IntSet.empty in

    let rec dfs (current : B.t) =
      let value = B.operate current in

      if not (IntSet.mem value !seen_results) then begin
        seen_results := IntSet.add value !seen_results;
        seen := ButtonComboSet.add current !seen;

        List.iter
          (fun new_op -> B.promote current new_op |> Option.iter dfs)
          input_ops
      end
    in

    dfs B.zero;

    !seen
end

module ThreeButtonCombo = struct
  type t =
    | Zero
    | One of operator
    | Two of operator * operator
    | Three of operator * operator * operator

  let compare = Stdlib.compare
  let zero : t = Zero

  let operate (ops : t) : int =
    match ops with
    | Zero -> 0
    | One op -> op_action op 0
    | Two (op1, op2) -> op_action op1 0 |> op_action op2
    | Three (op1, op2, op3) -> op_action op1 0 |> op_action op2 |> op_action op3

  let promote (ops : t) (op : operator) : t option =
    match ops with
    | Zero -> Some (One op)
    | One op1 -> Some (Two (op1, op))
    | Two (op1, op2) -> Some (Three (op1, op2, op))
    | Three (_, _, _) -> None
end

module UniqueThreeButtonCombos = UniqueCombos (ThreeButtonCombo)

module FourDigitCombo = struct
  type t = int

  let compare = Stdlib.compare
  let zero : t = 0
  let operate (ops : t) : int = ops

  let promote (ops : t) (op : operator) : t option =
    let v = op_action op ops in
    if v >= 10_000 then None else Some v
end

module UniqueFourDigitButtonCombos = UniqueCombos (FourDigitCombo)

let () =
  let parse_operators input =
    let parse_one op_string =
      let digit c = Char.code c - Char.code '0' in
      match op_string with
      | "oct" -> Oct
      | "bksp" -> Backspace
      | _ -> (
          match List.of_seq (String.to_seq op_string) with
          | [ '*'; d ] -> Mul (digit d)
          | [ '/'; d ] -> Div (digit d)
          | [ a; '-'; '>'; b ] -> Swap (a, b)
          | [ d ] -> Push (digit d)
          | _ -> failwith ("bad op: " ^ op_string))
    in

    input |> String.trim |> String.split_on_char ' '
    |> List.map (fun tok -> Scanf.sscanf tok "[%[^]]]" parse_one)
  in

  let test_input = "[9] [*9] [/2] [1->9] [oct] [bksp]" in
  let input_operators =
    (if Array.length Sys.argv > 1 && Sys.argv.(1) = "test" then test_input
     else In_channel.with_open_text "inputs/day5.txt" In_channel.input_all)
    |> parse_operators
  in

  UniqueThreeButtonCombos.find input_operators
  |> UniqueThreeButtonCombos.ButtonComboSet.to_list
  |> List.map ThreeButtonCombo.operate
  |> List.fold_left ( + ) 0 |> Printf.printf "Sum: %d\n";

  UniqueFourDigitButtonCombos.find input_operators
  |> UniqueFourDigitButtonCombos.ButtonComboSet.to_list
  |> List.map FourDigitCombo.operate
  |> List.fold_left ( + ) 0 |> Printf.printf "Sum: %d\n"
