-module(erlang_list_comprehension).
-export([generate_sequence/0, save_to_random_file/0]).

% Generate a sequence using list comprehension
generate_sequence() ->
    % Example: Generate squares of numbers from 1 to 10
    [X*X || X <- lists:seq(1, 10)].

% Save the sequence to a file with a random name
save_to_random_file() ->
    Sequence = generate_sequence(),
    RandomSuffix = integer_to_list(rand:uniform(1000000)),
    FileName = "sequence_output_" ++ RandomSuffix ++ ".txt",
    Content = io_lib:format("~p~n", [Sequence]),
    ok = file:write_file(FileName, Content),
    io:format("Sequence ~p saved to file: ~s~n", [Sequence, FileName]),
    {FileName, Sequence}.

% Main function to run the program
main() ->
    % Seed the random number generator
    rand:seed(exs1024),
    % Generate and save the sequence
    save_to_random_file().