defmodule Ws.Socket do
  @behaviour :cowboy_websocket

  @opcodes %{
    0 => %{
      type: :hello,
      module: Ws.Socket.Messages.Hello
    },
    1 => %{
      type: :heartbeat,
      module: Ws.Socket.Messages.Heartbeat
    },
    2 => %{
      type: :heartbeat_ack,
      module: Ws.Socket.Messages.HeartbeatAck
    }
  }

  def init(request, state) do
    {:cowboy_websocket, request, state}
  end

  def websocket_init(state) do
    websocket_info(
      {:broadcast,
       %Ws.Socket.Messages.Hello{
         heartbeat_interval: 15_000
       }},
      state
    )
  end

  defp parse_msg(msg = %{"op" => op}, state) when :erlang.is_map_key(op, @opcodes) do
    handler = @opcodes[op]
    handler.module.handler(msg, state)
  end

  defp parse_msg(_msg, state) do
    {:ok, state}
  end

  def websocket_handle({:text, msg}, state) do
    try do
      msg
      |> Jason.decode!()
      |> parse_msg(state)
    rescue
      _ ->
        IO.puts("Failed to parse message: #{msg}")

        {:ok, state}
    end
  end

  def websocket_handle(_data, state) do
    {:ok, state}
  end

  def websocket_info({:broadcast, %{__opcode__: op} = msg}, state) do
    {:reply,
     {:text,
      Jason.encode!(%{
        op: op,
        d: msg
      })}, state}
  end

  def websocket_info(_info, state) do
    {:ok, state}
  end

  def terminate(_reason, _req, _state) do
    :ok
  end
end
