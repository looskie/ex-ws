defmodule Ws do
  use Application
  @port Application.compile_env(:ws, :port, 4000)

  def start(_type, _args) do
    IO.inspect("Starting WS on port #{@port}")

    children = [
      Plug.Cowboy.child_spec(
        scheme: :http,
        plug: Ws.Router,
        options: [port: @port, dispatch: dispatch(), protocol_options: [idle_timeout: :infinity]]
      )
    ]

    opts = [strategy: :one_for_one, name: Ws.Supervisor]
    Supervisor.start_link(children, opts)
  end

  defp dispatch do
    [
      {:_,
       [
         {"/ws", Ws.Socket, []},
         {:_, Plug.Cowboy.Handler, {Ws.Router, []}}
       ]}
    ]
  end
end
