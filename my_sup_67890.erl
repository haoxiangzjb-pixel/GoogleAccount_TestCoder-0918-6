-module(my_sup_67890).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    ChildSpecs = [
        {my_worker_11111, 
         {my_worker_11111, start_link, []},
         permanent,
         5000,
         worker,
         [my_worker_11111]}
    ],
    {ok, {{one_for_one, 5, 10}, ChildSpecs}}.