# State Manager Gen Server

This is an Erlang gen_server implementation for managing state. It provides the following functionality:

## API Functions

- `start_link(InitialData)` - Starts the gen_server with initial data
- `stop(Pid)` - Stops the gen_server
- `get_state(Pid)` - Retrieves the current state
- `update_state(Pid, NewData)` - Updates the state with new data
- `reset_state(Pid)` - Resets the state to undefined

## Usage Example

```erlang
% Start the gen_server with initial data
{ok, Pid} = state_manager_gen_server:start_link("initial_value").

% Get the current state
{ok, Value} = state_manager_gen_server:get_state(Pid).

% Update the state
state_manager_gen_server:update_state(Pid, "new_value").

% Reset the state
state_manager_gen_server:reset_state(Pid).

% Stop the gen_server
state_manager_gen_server:stop(Pid).
```

## Features

- Process state encapsulation
- Synchronous calls for state operations
- Proper gen_server behavior implementation
- State reset functionality