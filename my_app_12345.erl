-module(my_app_12345).
-behaviour(application).

-export([start/2, stop/1]).

start(_StartType, _StartArgs) ->
    my_sup_67890:start_link().

stop(_State) ->
    ok.