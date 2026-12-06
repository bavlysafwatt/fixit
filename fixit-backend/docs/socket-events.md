# Socket.IO events

The real-time server is attached to the same HTTP server as the REST API.
Messages are only sent through REST; sockets deliver live events.

## Connection

```js
const socket = io(BASE_URL, {
  auth: { token: accessToken },
});
```

- `auth.token` is the JWT access token.
- The server verifies the token (HS256) and the session ID inside it.
- Invalid or missing token: the connection is rejected with `UNAUTHORIZED`.
- On connect, the socket joins:
  - `user:<userId>` - private user room
  - `session:<sessionId>` - private session room
- The socket is disconnected when the access token expires. The app refreshes
  the token and reconnects.
- Logging out disconnects that session's sockets.

## Client to server

### `job:join`

Join the room of a job you participate in (customer owner or assigned technician).

```js
socket.emit('job:join', { jobId }, (ack) => {
  // ack = { ok: true }
  // or   { ok: false, error: 'FORBIDDEN' | 'NOT_FOUND' }
});
```

## Server to client

### `message:new`

Sent to the job room after a message is saved over REST.

```json
{
  "id": "6730f0a1b2c3d4e5f6a7b8c9",
  "jobId": "6730f0a1b2c3d4e5f6a7b8ca",
  "senderId": "6730f0a1b2c3d4e5f6a7b8cb",
  "text": "I am on my way",
  "clientMessageId": "550e8400-e29b-41d4-a716-446655440000",
  "createdAt": "2026-12-05T10:00:00.000Z"
}
```

### `job:updated`

Sent to the participants' user rooms after accept, status change or cancellation.

```json
{
  "jobId": "6730f0a1b2c3d4e5f6a7b8ca",
  "status": "ACCEPTED"
}
```

Apps should reload the job over REST after receiving it.

## FCM payloads

Push notifications carry generic content only (no address or message text).

```json
{
  "type": "JOB_UPDATED",
  "jobId": "6730f0a1b2c3d4e5f6a7b8ca"
}
```

```json
{
  "type": "MESSAGE_NEW",
  "jobId": "6730f0a1b2c3d4e5f6a7b8ca"
}
```

All data values are strings.

- `JOB_UPDATED` is sent to the customer after acceptance or progress changes,
  and to the assigned technician after a cancellation.
- `MESSAGE_NEW` is sent to the other participant after a message.
- Invalid or unregistered device tokens are removed.

## Reconnect behavior

After reconnecting, apps should:

1. Rejoin job rooms with `job:join`.
2. Reload the job over REST.
3. Fetch message pages (`GET /jobs/:id/messages`) until they overlap known
   history or reach the end.
4. Deduplicate messages by message `id`.
