# llvm_multicompiler

## Description
llvm_multicompiler is the repository for testing and implementing the LLVM Multicompiler for binary diversification of ARIA firmware. 

## multicompiler-docker
The multicompiler-docker folder includes a Docker container, associated files, and instructions to build and run the container and compile with clang.

# 25 July Demo
- The **Threshold** for the 25 July demo is ARIA firmware is compiled by the LLVM Multicompiler.
- The **Objective** for the 25 July demo is ARIA firmware is compiled by the LLVM Multicompiler and two other diversified copies.

## Diversification Steps for Demo
1. Compile the C/C++ file normally

For C (replace output with name of output file and source with name of source file):
```
clang -o <output>.bin <source>.c
```

For C++ (replace output with name of output file and source with name of source file):
```
clang++ -o output.bin source.cpp
```

2. Compile the file again using the diversification options as specified in the [multicompiler-docker folder](https://code.fathom5.cutie.services/aria/llvm_multicompiler/-/blob/main/multicompiler-docker/README.md)

For C (replace output2 with name of output file and source with name of source file):
```
clang \
  -fno-stack-protector \
  -frandom-seed=1234 \
  -mllvm -randomize-machine-registers \
  -mllvm -shuffle-stack-frames \
  -mllvm -shuffle-globals \
  -mllvm -randomize-function-list \
  -Xclang -nop-insertion \
  -o output2.bin \ 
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

3. Check if the binaries are different using the ```diff``` command
```
diff output.bin output2.bin
```

If completed correctly, expect the following output:
```
Binary files output.bin and output2.bin differ
```
Repeat the process for as many diversified versions needed. 

Diversification metrics will be identified in the future to determine if the diversification is sufficient for ARIA firmware to prevent ROP attacks.

## Documentation
- [The LLVM Compiler Infrastructure](https://llvm.org/)
- [LLVM Multicompiler GitHub Repo](https://github.com/securesystemslab/multicompiler?tab=License-1-ov-file)
- [LLVM Multicompiler Docker Original Repo](https://github.com/SunnyJames/multicompiler-docker#)