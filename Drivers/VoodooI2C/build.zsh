#!/bin/zsh
set -euo pipefail
umask 077
stage="${0:A:h}"
task="${stage:h:h}"
sdk="${MACKERNELSDK:?Set MACKERNELSDK to the MacKernelSDK checkout}"
input="$stage/VoodooInput-1.1.6/VoodooInput"
src="$stage/Source"
clang=/Library/Developer/CommandLineTools/usr/bin/clang
/bin/mkdir -p "$stage/build"
flags=(-arch x86_64 -mmacosx-version-min=10.11 -mkernel -nostdinc -isystem "$sdk/Headers" -isystem "$sdk/Headers/iokit" -isystem "$sdk/Headers/libkern" -I "$input" -DKERNEL -DKERNEL_PRIVATE -DDRIVER_PRIVATE -DAPPLE -D__APPLE__ -fno-common -fno-builtin -fstack-protector-strong -mno-red-zone -msoft-float -mno-sse -mno-sse2 -O2)
sources=("$src"/VoodooI2C/VoodooI2C/**/*.cpp "$src"/Dependencies/helpers.cpp "$src"/Dependencies/VoodooI2CACPIResourcesParser/*.cpp "$src"/"Multitouch Support"/**/*.cpp)
objects=()
for source in "${sources[@]}"; do
  output="$stage/build/${source:t:r}.o"
  "$clang" "${flags[@]}" -std=gnu++11 -fapple-kext -fno-rtti -fno-exceptions -c "$source" -o "$output"
  objects+=("$output")
done
cat > "$stage/build/module.c" <<'C'
#include <mach/mach_types.h>
#include <mach/kmod.h>
extern kern_return_t _start(kmod_info_t *, void *);
extern kern_return_t _stop(kmod_info_t *, void *);
KMOD_EXPLICIT_DECL(com.alexandred.VoodooI2C, "2.9.1", _start, _stop)
__attribute__((visibility("hidden"))) kmod_start_func_t *_realmain = 0;
__attribute__((visibility("hidden"))) kmod_stop_func_t *_antimain = 0;
__attribute__((visibility("hidden"))) int _kext_apple_cc = __APPLE_CC__;
C
"$clang" "${flags[@]}" -c "$stage/build/module.c" -o "$stage/build/module.o"
"$clang" -arch x86_64 -mmacosx-version-min=10.11 -nostdlib -Wl,-kext -Wl,-no_fixup_chains -Wl,-undefined,dynamic_lookup "${objects[@]}" "$stage/build/module.o" -L"$sdk/Library/x86_64" -lkmod -o "$stage/build/VoodooI2C"
/usr/bin/file "$stage/build/VoodooI2C"
