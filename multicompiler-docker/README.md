
## multicompiler-docker
This project is a docker environment for the UC Irvine / Secure Systems Lab Multicompiler

The project hasn't been maintained in many years, so the build enviornment depends on old libraries and environments until it can be updated to current. 

## System Specific Dockerfile Changes
Note: Some commands in the Dockerfile are specific to system architecture. 
- Lines 41-43: Uncomment the line relevant to your system architecture
```
# The libcrypto library might be in /usr/lib/x86_64-linux-gnu; create a symlink in /usr/lib.
# RUN ln -s /usr/lib/x86_64-linux-gnu/libcrypto.so.1.0.0 /usr/lib/libcrypto.so.1.0.0 || true
# RUN ln -s /usr/lib/aarch64-linux-gnu/libcrypto.so.1.0.0 /usr/lib/libcrypto.so.1.0.0 || true  
```
- Line 75: Change the DLLVM_TARGETS_TO_BUILD to match your system architecture
```
-DLLVM_TARGETS_TO_BUILD="X86" \ # For x86
```
or
```
-DLLVM_TARGETS_TO_BUILD="AArch64" \ # For ARM
```
## Build
To build the docker image: 
```
./build.sh 
```
or
```
docker build -t multicompiler .
```

## Run
To run and mount a workspace directory: 
```
./run.sh
```
or
``` 
docker run -it -v $(pwd)/workspace:/workspace multicompiler
```

## Compile
To compile with clang and basic options and no randomization
```
clang -o output.bin source.c 
```

To compile with clang and diversification options
```
clang \
  -fno-stack-protector \
  -frandom-seed=1234 \
  -mllvm -randomize-machine-registers \
  -mllvm -shuffle-stack-frames \
  -mllvm -shuffle-globals \
  -mllvm -randomize-function-list \
  -Xclang -nop-insertion \
  -o output.bin \ 
  source.c 
```


LTO may need additional pre-requisites installed
```
clang \
    -flto \
    -Wl,-plugin-opt=random-seed="$SEED" \
    -Wl,-plugin-opt=randomize-function-list \
    -Wl,-plugin-opt=randomize-machine-registers \
    -Wl,-plugin-opt=shuffle-stack-frames \
    -Wl,-plugin-opt=shuffle-globals \
    -Wl,-plugin-opt=nop-insertion \
    -o output.bin \
    source.c
```

