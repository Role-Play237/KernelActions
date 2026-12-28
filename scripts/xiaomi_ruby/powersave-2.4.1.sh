#!/bin/bash
set -euo pipefail

echo "Applying powersave tweaks for MoonWake 2.4.1"

# Switch timer frequency from 300 Hz to 250 Hz (fewer idle wakeups)
if [ -f arch/arm64/configs/ruby_defconfig ]; then
  sed -i 's/^CONFIG_HZ_300=y$/# CONFIG_HZ_300 is not set\nCONFIG_HZ_250=y/' arch/arm64/configs/ruby_defconfig
fi

# Disable SUSFS kernel logging overhead
if [ -f arch/arm64/configs/vendor/susfs.config ]; then
  sed -i 's/^CONFIG_KSU_SUSFS_ENABLE_LOG=y/CONFIG_KSU_SUSFS_ENABLE_LOG=n/' arch/arm64/configs/vendor/susfs.config
fi

echo "Done applying powersave tweaks."
