#!/bin/bash
cd ~/loader/src

# 1. Corrigir binary.c: adicionar include e ajustar return
sed -i '1i#include <unistd.h>' binary.c
sed -i 's/return;/return FALSE;/g' binary.c

# 2. Adicionar includes nos arquivos que faltam
for f in main.c server.c util.c connection.c telnet_info.c; do
    if [ -f "$f" ]; then
        sed -i '1i#include <unistd.h>\n#include <arpa/inet.h>\n#include <ctype.h>\n#include <sys/socket.h>\n#include <netinet/in.h>' "$f"
    fi
done

# 3. Adicionar includes específicos para CPU_SET
sed -i '1i#include <sched.h>' server.c

# 4. Adicionar include para rand() no util.c
sed -i '1i#include <stdlib.h>' util.c

echo "Correções aplicadas!"
