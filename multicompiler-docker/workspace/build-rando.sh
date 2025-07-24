clang \
    --target=arm-linux-gnueabihf \
    --sysroot=/opt/arm-sysroot \
    -B/opt/arm-sysroot/usr/lib/gcc/arm-linux-gnueabihf/10 \
    -L/opt/arm-sysroot/usr/lib/gcc/arm-linux-gnueabihf/10 \
    -fno-stack-protector \
    -frandom-seed=1234 \
    -mllvm -randomize-machine-registers \
    -mllvm -shuffle-stack-frames \
    -mllvm -shuffle-globals \
    -mllvm -randomize-function-list \
    -Xclang -nop-insertion \
    -mllvm -nop-insertion-percentage=90 \
    hello.c -o hello-1234
