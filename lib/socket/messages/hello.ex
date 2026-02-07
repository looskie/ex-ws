defmodule Ws.Socket.Messages.Hello do
  @heartbeat_interval 15_000

  @derive {Jason.Encoder, only: [:heartbeat_interval]}

  @typedoc """
  The hello message is sent by the server to the client upon connection.
  """
  @type t() :: %{}

  @enforce_keys [:heartbeat_interval]
  defstruct heartbeat_interval: @heartbeat_interval, __opcode__: 0
end
