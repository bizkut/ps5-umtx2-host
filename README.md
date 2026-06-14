# ps5-umtx2-host

Simple PS5 UMTX2 host installer by bizkut.

This payload is hosted officially at:

```text
https://bizkut.github.io/umtx2
```

This builds a single installer ELF:

```sh
umtx2-host.elf
```

The installer embeds the payload, metadata, and icon, then installs the app as:

```text
Title ID: BIZK00001
Name:     UMTX2 Jailbreak
Icon:     assets/idlesauce.png
```

## Requirements

- PS5 payload SDK
- `PS5_PAYLOAD_SDK` environment variable pointing to the SDK path
- A supported C toolchain from the SDK

Example:

```sh
export PS5_PAYLOAD_SDK=/path/to/ps5-payload-sdk
```

## Build

Run:

```sh
make
```

This creates:

```text
umtx2-host.elf
```

During the build, `.payload.elf` is created temporarily so it can be embedded into the installer. It is removed automatically after the build.

## Use

1. Build `umtx2-host.elf`.
2. Send or run `umtx2-host.elf` with your normal PS5 payload loading method.
3. The installer creates the app directory under:

```text
/user/app/BIZK00001
```

It installs:

```text
/user/app/BIZK00001/payload.elf
/user/app/BIZK00001/sce_sys/param.json
/user/app/BIZK00001/sce_sys/icon0.png
```

The installed home screen entry should appear as `UMTX2 Jailbreak`.

## Clean

Remove build outputs:

```sh
make clean
```

## Notes

- The local icon file is `assets/idlesauce.png`, but it is installed on the PS5 as `sce_sys/icon0.png`.
- Use this only on hardware you own or have permission to test.
