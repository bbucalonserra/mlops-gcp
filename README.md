# mlops-gcp

Deploy ML model with docker in Google Cloud Platform.

---

## Conteinerização
### Ambiente virtual

**1. Instalar o virtualenv:**

```shell
pip install virtualenv
```

**2. Criar o env nativo** (no Windows, os executáveis ficam em `scripts`):

```shell
python -m venv .venv
```

**3. Ativar o env:**

```shell
source .venv/scripts/activate
```

Adicionar o env (`.venv`) no `.gitignore`.
Para sair: `deactivate`.

**4. No VS Code:** `Ctrl + Shift + P` -> `Python: Select Interpreter`, e apontar para o interpretador do `.venv`.

**5. Criar o requirements:**

```shell
pip freeze > requirements.txt
```

Para reinstalar as dependências em outra máquina, basta: `pip install -r requirements.txt`. O comando a cima vai colocar tudo que está instalado **atualmente** no arquivo de texto, se algo for instalado depois, ele não vai automaticamente.

---

### Pre-commit

**6. Adicionar o pre-commit** para rodar tudo de uma vez. Ele configura um hook no git (uma ação) disparado a partir de um evento do repositório (um commit, por exemplo).

```shell
pip install pre-commit
```

Documentação: https://pre-commit.com/

A documentação indica criar o arquivo `.pre-commit-config.yaml`. É nele que os hooks são ajustados.

Com o hook configurado, ao commitar, tudo que foi instalado no env é registrado no `requirements.txt`. E como o `.venv` está no `.gitignore`, o `requirements.txt` preserva as dependências sem que o env em si suba para o repositório.

Depois, é necessário rodar `pre-commit install -c .pre-commit-config.yaml` para instalar dentro do `.git` o hook, que irá rodar o `pre-commit-config.yaml` junto ao commit.

---

### Shell script

**7. Adicionar o arquivo `install.sh`.**

O `.sh` é um shell script: um arquivo de texto com uma sequência de comandos de terminal (normalmente Bash), executados de cima para baixo. É o equivalente ao `.bat` ou ao `.ps1` no Windows.

Para rodar: `. install.sh`, ou seja, `. <arquivo>.sh`.

**8. Criar `.env`**
O arquivo `.env` ficará armazenado na pasta raiz de `ingestion`. Ele é responsável por ter variáveis que não irão subir no repositório final, para que nao seja compartilhado variáveis, nomes de projetos, IDs e afins.

### Docker

**9. Primeiros comandos.**

Ao rodar `docker run hello-world` no terminal bash, o Docker procura a imagem localmente. Se não encontrar, busca no Docker Hub (é preciso estar com o Docker aberto no Windows).

Comandos:

* `docker ps` - lista os containers da máquina, mas é orientado a processos. Ou seja, se o processo termina, o container não aparece mais.
* `docker ps -a` - aí sim aparece o hello-world (criado a partir da imagem trazida do hub).
* `docker run hello-world` - executa a tarefa e o container entra em estado de inatividade.
* `docker rm <id-container>` - deleta o container (as instâncias, rodando ou paradas).
* `docker rmi <imagem>` - deleta a imagem (o template a partir do qual os containers são criados).
* `docker pull <hello-world>` - traz a imagem (hello-world) do hub.

**10. Docker ignore.**

Adicionar o `.dockerignore` e incluir o `__pycache__`.

**11. Dockerfile.**

Adicionar o `Dockerfile` e começar as configurações da imagem.
Sempre declarar a definição de sintaxe no topo do arquivo, e então escrever as configurações.

Para construir a imagem a partir do que foi definido no Dockerfile:

```shell
docker build --tag docker-python .
```

> **NOTA:** precisa ser em um terminal à parte. Navegar até o diretório do repositório e só então rodar (não é para rodar dentro do `.venv`).

Ao dar `docker images`, a imagem já aparece, mas ainda sem container, porque até aqui só foi construída a imagem.

Então agora:

```shell
docker run docker-python
```

Abrindo outro terminal e rodando `docker ps`, o container aparece como running.

Se o terminal for fechado, o container para. Nesse caso, dá para subir de novo com:

```shell
docker start <id-container>
```

**12. Entrar no container:**

```shell
docker exec -it <container-id> bash
```

Assim entra-se no container, na "máquina". Vai aparecer `/app`; ao dar um `ls`, aparecem os elementos do projeto. Ao dar um `cd ..`, aparecem os diretórios de uma máquina Linux.

**13. Inspecionar o container:**

```shell
docker inspect <id-container>
```

Serve para ver as configurações do ambiente:

* gateway
* ip
* variáveis de ambiente (como o `path`)


## Google Cloud Platform (GCP)

### Preparação de Ambiente
Primeiro passo será executar o que aprendeu-se anteriormente, iniciando do zero:

1. Criar o ambiente `python -m venv .venv`
2. Ativar o ambiente `source .venv/scripts/activate`
3. Instalar as bibliotecas utilizadas, aqui iremos utilizar para ingestão `pip install fastapi uvicorn google-cloud-bigquery`:

    3.1 fastAPI para disponibilizar o programa de transferência entre cloud storage e Big Query
    3.2 uvicorn, necessário para disponibilizar via fastAPI
    3.3 google-cloud-bigquery, o Big Query em si

4. Gerar o requirements.txt
5. Gerar install.sh para, próximos usuários, gerarem automaticamente.


### 
