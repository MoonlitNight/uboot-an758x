# Nokia XG-140G-TF overlay

Nokia XG-140G-TF (AN7581, SPI NAND) board support is kept as an additive
overlay: only new files are added and no upstream-owned file is modified.
This keeps `git merge upstream/main` conflict-free.

- Defconfig: `configs/an7581_nokia_xg-140g-tf_defconfig`
- Devicetree: `dts/upstream/src/arm64/airoha/an7581-nokia-xg-140g-tf.dts`
- U-Boot dtsi: `arch/arm/dts/an7581-nokia-xg-140g-tf-u-boot.dtsi`
- Environment: `board/airoha/an7581/an7581_nokia_xg-140g-tf.env`

## Build

Set the same toolchain variables as for the upstream build script:

```sh
export CROSS_COMPILE=/path/to/aarch64-linux-musl-
export ARM32_CROSS_COMPILE=/path/to/arm-none-eabi-
export MBEDTLS_DIR=/path/to/mbedtls-3.4.1
export BUILD_JOBS=$(nproc)

./scripts/build-an758x-xg-140g-tf.sh
```

The script is a thin wrapper around the upstream `scripts/build-an758x.sh`:
it inserts the `xg-140g-tf` case into a temporary copy at run time and never
edits the upstream script. Artifacts are written to `output/xg-140g-tf/`.
A matching standalone GitHub Actions workflow is in
`.github/workflows/build-xg-140g-tf.yml`.

## Upstream sync

`main` is `upstream/main` plus one overlay commit. After an upstream update:

```sh
git fetch upstream
git merge upstream/main
```
