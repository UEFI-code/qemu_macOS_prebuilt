export DYLD_LIBRARY_PATH=$PWD/bin/lib
$PWD/bin/qemu-system-x86_64 \
  -m 4096 \
  -smp 2 \
  -drive file=win.img,format=raw,if=ide \
  -cdrom win.iso \
  -boot order=d \
  -vga std \
  -netdev user,id=net0,hostfwd=tcp::3389-:3389 \
  -device e1000,netdev=net0