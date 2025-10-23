%% OTP Application Supervision Tree
%%
%% This file represents the complete supervision tree structure:
%%
%% Application: simple_app
%%     |
%%     +-- Supervisor: simple_sup (one_for_one strategy)
%%         |
%%         +-- Worker: worker1 (gen_server)
%%         |
%%         +-- Worker: worker2 (gen_server)
%%
%% The supervision tree follows OTP design principles:
%% 1. The application module starts the top-level supervisor
%% 2. The supervisor manages child processes with restart strategies
%% 3. Each worker is a gen_server process implementing business logic
%%
%% Restart Strategy:
%% - one_for_one: If a child process terminates, only that process is restarted
%% - Max restart intensity: 5 restarts in 10 seconds
%% - Child processes have permanent restart type (always restarted)
%%
%% Example usage:
%%   1> application:start(simple_app).
%%   2> gen_server:call(worker1, some_request).
%%   3> application:stop(simple_app).

-module(otp_supervision_tree_m8w3x9).
-export([description/0]).

description() ->
    "OTP Supervision Tree: simple_app -> simple_sup -> [worker1, worker2]".

%% Application module - defines application behavior
%% -module(simple_app).
%% -behaviour(application).
%% -export([start/2, stop/1]).
%%
%% start(_StartType, _StartArgs) ->
%%     simple_sup:start_link().
%%
%% stop(_State) ->
%%     ok.

%% Supervisor module - manages child processes
%% -module(simple_sup).
%% -behaviour(supervisor).
%% -export([start_link/0]).
%% -export([init/1]).
%% 
%% -define(CHILD(I, Type), {I, {I, start_link, []}, permanent, 5000, Type, [I]}).
%%
%% start_link() ->
%%     supervisor:start_link({local, ?MODULE}, ?MODULE, []).
%%
%% init([]) ->
%%     ChildSpecs = [
%%         ?CHILD(worker1, worker),
%%         ?CHILD(worker2, worker)
%%     ],
%%     {ok, {{one_for_one, 5, 10}, ChildSpecs}}.

%% Worker modules - implement actual functionality
%% -module(worker1). % and worker2
%% -behaviour(gen_server).
%% % ... gen_server callbacks