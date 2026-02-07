defmodule Ws.Socket.Messages.HeartbeatAck do
  @derive {Jason.Encoder, only: [:latency]}

  @type t() :: %{
          latency: integer()
        }

  @enforce_keys [:latency]
  defstruct latency: nil, __opcode__: 2
end
