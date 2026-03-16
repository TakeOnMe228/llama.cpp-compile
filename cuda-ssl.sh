#!/bin/bash
cd /home/WhoGivesAFuck/llama.cpp
rm -rf build

cmake -B build -DGGML_CUDA=ON -DLLAMA_OPENSSL=ON


cmake --build build --config Release -t llama-server --parallel $(nproc)
