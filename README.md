# Trabalho Final de DevOps

Microsserviço em FastAPI com dois endpoints. `GET /` retorna a mensagem da API, e `GET /health` retorna `{"status":"ok"}`.

## Pipeline no GitHub Actions

O workflow roda a cada push. Também é possível iniciá-lo em **Actions → CI/CD da API → Run workflow**. [Arquivo do workflow](.github/workflows/ci-cd.yml)

| Etapa | O que acontece |
| --- | --- |
| **Test** | O `pytest` verifica o código HTTP e o JSON das duas rotas. |
| **Build** | O Docker constrói a imagem `devops-api:local`. |
| **Deploy Kubernetes** | O workflow carrega a imagem no cluster temporário do kind, aplica os manifestos, espera o rollout e consulta `/health` pelo Service. |
| **Deploy Nomad** | O workflow inicia um agente de desenvolvimento no runner, executa o job com a mesma imagem e consulta `/health` na porta `8081`. |

Os deploys usam a imagem criada pelo **Build** no mesmo job. Se **Test** falhar, o build e os deploys são pulados. Abra uma execução na aba **Actions** para ver os logs de cada etapa.

## Manifestos Kubernetes

- O **Deployment** sobe uma réplica da API com a imagem `devops-api:local`. A verificação de prontidão consulta `/health` antes que o pod receba tráfego pelo Service. [k8s/deployment.yaml](k8s/deployment.yaml)
- O **Service** usa o tipo `ClusterIP` e encaminha o tráfego na porta `8000` para o pod. [k8s/service.yaml](k8s/service.yaml)

## Job do Nomad

O job `devops-api` usa o driver Docker para rodar uma instância da API com a mesma imagem. Ele mapeia a porta `8081` do host para a porta `8000` do contêiner. [nomad/api.nomad.hcl](nomad/api.nomad.hcl)

## Executar localmente

Com o Docker em execução, rode na raiz do repositório:

```powershell
docker build -t devops-api:local .
docker run --rm -p 127.0.0.1:8000:8000 devops-api:local
```
