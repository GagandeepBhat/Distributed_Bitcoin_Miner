-module(main).
-export([starter/0]).

input_reader() -> io:get_line("Enter the number of 0s in the bitcoin: ").

searcher(Target, N) -> 
    Input_Str = "gbhat1" ++ integer_to_list(N),
    Hashed_Str = sha256_hex(Input_Str),
    case zeros_checker(Hashed_Str, Target) of
        true -> io:format("~s\t~s~n", [Input_Str, Hashed_Str]);
        false -> searcher(Target, N+1)
        end.

sha256_hex(Input_Str) -> 
    application:ensure_all_started(crypto),
    Bin = list_to_binary(Input_Str),
    Hex = binary:encode_hex(crypto:hash(sha256, Bin)),
    binary_to_list(Hex).

zeros_checker(Hashed_Str, Target) ->
    Zero_Str = lists:duplicate(Target, $0),
    lists:prefix(Zero_Str, Hashed_Str).


starter() -> 
    Target = list_to_integer(string:trim(input_reader())),
    searcher(Target, 0).

worker(Target, N, End) when N =< End ->
    