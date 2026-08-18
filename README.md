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