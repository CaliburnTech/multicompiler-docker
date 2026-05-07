
## multicompiler-docker
This project is a docker environment for the UC Irvine / Secure Systems Lab Multicompiler

The project hasn't been maintained in many years, so the build enviornment depends on old libraries and environments until it can be updated to current. 

The multicompiler-docker projecxt includes a Docker container, associated files, and instructions to build and run the container and compile with clang.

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

1. Compile the C/C++ file normally

For C (replace output with name of output file and source with name of source file):
```
clang -o <output>.bin <source>.c
```

For C++ (replace output with name of output file and source with name of source file):
```
clang++ -o output.bin source.cpp
```

2. Compile the file again using the diversification options 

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

For C++ (replace output2 with name of output file and source with name of source file):
```
clang++ \
  -fno-stack-protector \
  -frandom-seed=1234 \
  -mllvm -randomize-machine-registers \
  -mllvm -shuffle-stack-frames \
  -mllvm -shuffle-globals \
  -mllvm -randomize-function-list \
  -Xclang -nop-insertion \
  -o output2.bin \ 
  source.cpp 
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

Check if the binaries are different using the ```diff``` command
```
diff output.bin output2.bin
```

If completed correctly, expect the following output:
```
Binary files output.bin and output2.bin differ
```
Repeat the process for as many diversified versions needed. 

Diversification metrics will be identified in the future to determine if the diversification is sufficient to prevent ROP attacks.

## Documentation
- [The LLVM Compiler Infrastructure](https://llvm.org/)
- [LLVM Multicompiler GitHub Repo](https://github.com/securesystemslab/multicompiler?tab=License-1-ov-file)
- [LLVM Multicompiler Docker Original Repo](https://github.com/SunnyJames/multicompiler-docker#)
