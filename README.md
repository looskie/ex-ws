# ex-ws

An Elixir WebSocket server built with Cowboy and Plug.

## Getting Started

```bash
# Install dependencies
mix deps.get

# Run the server
mix run --no-halt
```

The server starts on port 4000 by default.

## Endpoints

| Path      | Description        |
| --------- | ------------------ |
| `GET /`   | Just a lander      |
| `GET /ws` | WebSocket endpoint |

## WebSocket Protocol

All messages are JSON with the following structure:

```json
{
  "op": <opcode>,
  "d": <data>
}
```

### Opcodes

| Opcode | Name         | Direction        | Description                                                                                          |
| ------ | ------------ | ---------------- | ---------------------------------------------------------------------------------------------------- |
| 0      | Hello        | Server -> Client | An introduction message that gives some metadata, specifically how often you should send a heartbeat |
| 1      | Heartbeat    | Client -> Server | Client heartbeat                                                                                     |
| 2      | HeartbeatAck | Server -> Client | Server acknowledges heartbeat                                                                        |

### Message Flow

1. Client connects to `/ws`
2. Server sends `Hello` with `heartbeat_interval`
3. Client must send `Heartbeat` within the interval
4. Server responds with `HeartbeatAck`

### Message Examples

**Hello (Server -> Client)**

```json
{
  "op": 0,
  "d": {
    "heartbeat_interval": 15000 // how frequent the client should send heartbeats in milliseconds
  }
}
```

**Heartbeat (Client -> Server)**

```json
{
  "op": 1,
  "d": {
    "sent_at": 1707235200000 // unix timestamp in milliseconds
  }
}
```

**HeartbeatAck (Server -> Client)**

```json
{
  "op": 2,
  "d": {
    "latency": 1 // milliseconds btw
  }
}
```

## Configuration

Set the port via config:

```elixir
# config/config.exs
config :ws, port: 4000
```
