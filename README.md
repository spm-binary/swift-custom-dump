# swift-custom-dump

SwiftPM binary mirror for `pointfreeco/swift-custom-dump`.

Upstream package:
`https://github.com/pointfreeco/swift-custom-dump`

This package preserves the upstream package identity and public product name,
while serving release-hosted XCFramework artifacts built by:
`https://github.com/spm-binary/swift-custom-dump-artifacts`

## SwiftPM Mirror

Configure SwiftPM to redirect the upstream URL to this binary mirror:

```sh
swift package config set-mirror \
  --original https://github.com/pointfreeco/swift-custom-dump \
  --mirror https://github.com/spm-binary/swift-custom-dump.git
```

Available product:

- `CustomDump`
