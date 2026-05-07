clang \
    --target=arm-linux-gnueabihf \
    --sysroot=/opt/arm-sysroot \
    -B/opt/arm-sysroot/usr/lib/gcc/arm-linux-gnueabihf/10 \
    -L/opt/arm-sysroot/usr/lib/gcc/arm-linux-gnueabihf/10 \
    hello.c -o hello-vanilla
