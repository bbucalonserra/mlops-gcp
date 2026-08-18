# mlops-gcp
Deploy ML model with docker in Google Cloud Platform.



1. Instalar virtual env:
```shell
pip install virtualenv
```

2. Env nativo (esta em Scripts )
```shell
python -m venv .venv
```

3. Ativa env
```shell
source .venv/Scripts/activate
```

Adiciona o env (.venv) no gitignore.
Para sair: `deactivate`

4. No vs code: Control Shit P -> Python: Select Interpreter

5. Criar o requirements:
```shell
pip freeze > requirements.txt
```

Pra usar, é só: pip install -r requirements.txt

6. Adicionar pre commit pra instalar tudo de uma vez. Ele seta um hook pro git (uma ação) a partir 
de uma ação no github (um commit por ex).
```shell
pip install pre-commit
```

https://pre-commit.com/

Na documentação, cita para adicionar um arquivo `.pre-commit-config.yaml`
Ajustar pre-commit do .yaml.
Agora ao commitar, tudo que foi instalado ele adiciona no requirements.txt.
E como o .venv esta no gitignore, o requirements mantem as dependencias sem subir para repo.

7. Adicionar arquivo `install.sh`

O .sh é um shell script, arquivo de texto com sequencia de comandos terminal shell (normalmente Bash) que 
executa de cima para baixo. É equivalente ao .bat ou .ps1 no Windows.

Para rodar: `. install.sh`, ou seja `. <arquivo>.sh`.

8. Docker
Ao rodar docker run hello-world no terminal bash, ele vai procurar uma imagem no meu local. Se nao encontrar,
ele procura no hub (precisa estar com docker aberto no windows).

Comandos:
`docker ps` - Encontrar containers na máquina, porém é orientado a processos. Logo se o processo acaba, não encontra.
`docker ps -a` - Ai encontra o hello world (criado / trazido do hub)
`docker run hello-world` - Roda tarefa e entra em estado de inatividade
`docker rm <id da imagem>` - Deleta container (instancias, rodando ou paradas)
`docker rmi <imagem>` - Deleta imagem (template a partir pelos quais containers sao criados)
`docker pull <hello-world>` - Trazendo imagem (hello-world) do hub

9. Docker ignore
Adicionar `.dockerignore` e adicionar pycache

9. Docker file
Adicionar `.Dockerfile`, e começar configs para imagem.
Sempre adicionar definição de sintaxe.
Criar configurações.

Rodar o que foi colocado no dockerfile:
`docker build --tag docker-python .`

NOTA: precisa ser num terminal a parte, encontrar o diretorio do repositorio e so depois rodar (nao é pra ser no .venv.)

Ao dar docker images, agora aparece a imagem, porém sem container porque só foi feito uma imagem.

Entao agora:
`docker run docker-python`

Ai abrir outro terminal e rodar docker ps, aparece a imagem running.

Se fechar o terminal ele para de rodar. Entao pode-se rodar:
`docker start <id-container>`

Agora, para entrar no container:
`docker exec -it <container-id> bash`

Assim, entra-se no container, na "máquina". Vai aparecer "/app", se der um ls, vai aparecer os elementos. 
Se dar um ``cd ..`, vai ter os diretórios de uma máquina linux.


`docker inspect <id-container>` para ver as configurações do ambiente:
* gateway
* ip
* variaveis de ambiente (como path)

