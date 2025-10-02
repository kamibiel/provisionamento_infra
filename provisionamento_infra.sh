#!/bin/bash

#############################################################
# Script de Provisionamento de Infraestrutura (Usuários e Grupos)
# Autor: Gemini (IA do Google)
# Uso: sudo ./provisionamento_infra.sh
#############################################################

echo "Iniciando o provisionamento de usuários, grupos e diretórios..."

# 1. CRIAÇÃO DOS GRUPOS
# -----------------------------------------------------------
echo "Criando grupos de usuários..."

groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

echo "Grupos criados com sucesso."

# 2. CRIAÇÃO DOS DIRETÓRIOS E ATRIBUIÇÃO DE PERMISSÕES
# -----------------------------------------------------------
echo "Criando diretórios públicos..."

mkdir /publico
mkdir /adm
mkdir /ven
mkdir /sec

echo "Atribuindo permissões e proprietários aos diretórios..."

# Diretório /publico: Acesso total para todos (rwx para todos, 777)
chmod 777 /publico

# Demais diretórios:
# Proprietário (root), Grupo (GRP_XXX), Apenas grupo tem acesso total (rwx)
chown root:GRP_ADM /adm
chmod 770 /adm

chown root:GRP_VEN /ven
chmod 770 /ven

chown root:GRP_SEC /sec
chmod 770 /sec

echo "Diretórios e permissões configurados."

# 3. CRIAÇÃO DOS USUÁRIOS E ASSOCIAÇÃO AOS GRUPOS
# -----------------------------------------------------------
echo "Criando usuários e associando aos grupos..."

# Função para adicionar usuário e definir grupo primário/secundário
# useradd -m: Cria o diretório home
# -s /bin/bash: Define o shell padrão
# -p $(openssl passwd -1 Senha123): Define a senha criptografada (ATENÇÃO: Mude a senha!)
# -G: Adiciona a grupos suplementares (secundários)

# Usuários ADM
useradd carlos -m -s /bin/bash -p $(openssl passwd -1 Senha123) -G GRP_ADM
useradd maria -m -s /bin/bash -p $(openssl passwd -1 Senha123) -G GRP_ADM
useradd joao -m -s /bin/bash -p $(openssl passwd -1 Senha123) -G GRP_ADM

# Usuários VEN
useradd debora -m -s /bin/bash -p $(openssl passwd -1 Senha123) -G GRP_VEN
useradd sebastiana -m -s /bin/bash -p $(openssl passwd -1 Senha123) -G GRP_VEN
useradd roberto -m -s /bin/bash -p $(openssl passwd -1 Senha123) -G GRP_VEN

# Usuários SEC
useradd josefina -m -s /bin/bash -p $(openssl passwd -1 Senha123) -G GRP_SEC
useradd amanda -m -s /bin/bash -p $(openssl passwd -1 Senha123) -G GRP_SEC
useradd rogerio -m -s /bin/bash -p $(openssl passwd -1 Senha123) -G GRP_SEC

echo "Usuários criados e grupos atribuídos."

echo "Provisionamento concluído com sucesso!"
echo "Lembre-se de forçar a alteração das senhas padrão para segurança."