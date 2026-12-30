# periodlink — experimental / incomplete

**Important:** this currently cannot connect to Discord voice channels or output
audio. It is a Lavalink-protocol server prototype, not a production Lavalink
replacement. It requires Blood `0.0.27+`; Blood's networking, audio, and voice
APIs still need updates before real Discord voice playback can be implemented.
YouTube/SoundCloud extraction and real audio decoding are also not implemented.

periodlink is a small Lavalink v4-compatible audio control server written in
[Blood](https://github.com/anomalyco/blood). It implements the v4 REST API,
WebSocket session protocol, track codec, filters, resumable sessions, and
metadata-based local/HTTP audio sources.

This is a native Blood server rather than a JVM wrapper. HTTP and local files
are accepted as tracks and their metadata is simulated for player timing;
YouTube and other extractor-backed sources are not included.

## Running

Install Blood, then:

```sh
blood check
blood build --dev -o periodlink
./periodlink
```

The default listener is `0.0.0.0:2333` and the default password is
`youshallnotpass`. Copy `application.yml.example` to `application.yml` to
change these values.

## Validation

```sh
blood check
blood test
```

## API

The server exposes the Lavalink v4 endpoints under `/v4`, including player
sessions, track loading/decoding, stats, route-planner responses, and
`/v4/websocket`. REST requests require the configured `Authorization` header.
WebSocket connections additionally require `User-Id`.
