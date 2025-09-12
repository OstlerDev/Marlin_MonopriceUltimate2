#!/bin/sh
# Make sure you have installed platformio
pio run -e megaatmega2560
# ls -lh .pio/build/megaatmega2560/firmware.hex
shasum -a 256 .pio/build/megaatmega2560/firmware.hex | awk '{print $1}'

VERSION=3.0.0
OUTPUT=Release/V${VERSION}_MonopriceUltimate2_megaatmega2560_$(date +%Y%m%d_%H%M%S).hex
# Add a version file to the Release directory
cp .pio/build/megaatmega2560/firmware.hex ${OUTPUT}
# Log to console for convenience
echo "Compiled: ${OUTPUT}"

