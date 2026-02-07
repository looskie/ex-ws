defmodule Ws.Socket.Messages.Heartbeat do
  @derive {Jason.Encoder, only: [:sent_at, :__opcode__]}

  @type t() :: %{
          sent_at: integer()
        }

  @enforce_keys [:sent_at]
  defstruct sent_at: nil, __opcode__: 1

  def handler(%{"d" => %{"sent_at" => timestamp}}, state) do
    Ws.Socket.websocket_info(
      {:broadcast,
       %Ws.Socket.Messages.HeartbeatAck{
         latency: :os.system_time(:millisecond) - timestamp
       }},
      state
    )
  end
end
