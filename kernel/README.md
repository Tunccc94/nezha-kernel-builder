# Kernel build and KernelSU-Next

The GitHub Actions workflow at `.github/workflows/build-nezha-kernel.yml` builds the nezha kernel from the configured source branch. It currently enables KernelSU-Next and applies the existing out-of-tree include-path fixes during the build.

## BTF compatibility workaround

Run `51999884042` compiled KernelSU-Next successfully, then failed at `BTFIDS vmlinux` after `pahole` reached the per-CPU BTF variable limit. The workflow now checks that the runner's `pahole` supports `--skip_encoding_btf_vars`, then passes a wrapper as `PAHOLE` for the kernel build. The wrapper invokes the real binary with that option and preserves the other arguments. BTF generation remains enabled; BTF variable encodings are skipped.

This workaround is pending confirmation by a new CI run. A successful kernel link, AnyKernel3 package, and artifact upload are required before the build is considered green. No image from the failed run should be flashed.

## AnyKernel3 package configuration

The workflow configures the generated ZIP for the `boot` partition with automatic A/B slot detection. It uses `split_boot` and `flash_boot`, which skip ramdisk unpacking and repacking. Confirm that this matches the target device's partition layout before installing; the package has not been device-tested.

## Device installation status

Build success does not establish device compatibility. Verify the exact device, slot, boot images, and rollback path before any flash. Back up the original partitions first. Device flashing and boot testing have not been performed by this workflow.

## Remaining Block A work

This workflow covers the KernelSU-Next build integration (A1) and existing kernel configuration tweaks. SUSFS, loadable module packaging/installation, additional prepared modules, config-diff tooling, and device-side validation remain separate, unverified work.
