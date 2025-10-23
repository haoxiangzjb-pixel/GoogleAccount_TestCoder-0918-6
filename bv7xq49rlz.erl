%% Randomly named file containing OTP application supervisor tree
-module(bv7xq49rlz).
-behaviour(supervisor).

-export([start_link/0, init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % Define child specifications
    ChildSpecs = [
        % Example worker process
        #{id => example_worker,
          start => {example_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [example_worker]}
    ],
    % Return supervisor flags and child specifications
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    {ok, {SupFlags, ChildSpecs}}.