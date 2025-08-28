# k8s-fiap-challenge

<p align="center">
  <img src="https://img.shields.io/badge/Kubernetes-%23326CE5.svg?style=for-the-badge&logo=kubernetes&logoColor=white" alt="Kubernetes"/>
  <img src="https://img.shields.io/badge/docker-%230db7ed.svg?style=for-the-badge&logo=docker&logoColor=white" alt="Docker"/>
  <img src="https://img.shields.io/badge/node.js-6DA55F?style=for-the-badge&logo=node.js&logoColor=white" alt="Node.js"/>
  <img src="https://img.shields.io/badge/express.js-%23404d59.svg?style=for-the-badge&logo=express&logoColor=%2361DAFB" alt="Express.js"/>
</p>

O Kubernetes é uma plataforma de código aberto para orquestração e gerenciamento de contêineres. Para automatizar a implantação, o escalonamento e a operação de aplicações em contêineres, ele utiliza um conjunto de objetos e recursos. Os principais utilizados neste projeto são:

- **Pod**: É a menor unidade implantável no Kubernetes. Representa um agrupamento de um ou mais contêineres que compartilham os mesmos recursos de rede e armazenamento, além das especificações de como devem ser executados.

- **ReplicaSet**: Garante que um número especificado de réplicas de um Pod esteja sempre em execução. Embora seja um recurso fundamental, raramente é gerenciado diretamente. Em vez disso, ele serve como a base para o funcionamento dos Deployments.

- **Deployment**: É um objeto de nível superior que gerencia a implantação e o ciclo de vida dos Pods de forma declarativa. Ele utiliza ReplicaSets para realizar atualizações controladas (como _rolling updates_), rollbacks para versões anteriores e manter um histórico de revisões.

- **Service**: Expõe uma aplicação em execução em um conjunto de Pods como um serviço de rede. Ele fornece um ponto de acesso estável (um IP e uma porta fixos) para os Pods, abstraindo a natureza volátil deles. Os principais tipos são:

  - **ClusterIP**: Expõe o serviço apenas internamente no cluster.
  - **NodePort**: Expõe o serviço em uma porta estática em cada nó do cluster.
  - **LoadBalancer**: Expõe o serviço externamente usando um balanceador de carga do provedor de nuvem.

- **Ingress**: Atua como o ponto de entrada para o tráfego externo (HTTP/HTTPS) no cluster. Ele gerencia o acesso aos serviços, roteando as requisições com base em regras de host ou caminho, e pode fornecer funcionalidades como balanceamento de carga e terminação SSL.

- **HPA (Horizontal Pod Autoscaler)**: Escala automaticamente o número de Pods em um Deployment ou ReplicaSet com base em métricas observadas, como utilização de CPU ou memória. Isso melhora a performance da aplicação durante picos de demanda e economiza recursos em períodos de baixa utilização.

- **Probes (Sondas de Verificação)**: São mecanismos utilizados pelo Kubernetes para verificar a saúde dos contêineres. Elas ajudam a determinar se um contêiner está vivo, pronto para receber tráfego ou se já concluiu sua inicialização. Os três tipos são:

  - **Liveness Probe**: Verifica se a aplicação dentro do contêiner está em execução (viva). Se esta sonda falhar, o Kubernetes reinicia o contêiner.
  - **Readiness Probe**: Verifica se a aplicação está pronta para aceitar requisições. Se falhar, o Kubernetes para de enviar tráfego para o Pod até que a sonda passe novamente.
  - **Startup Probe**: Verifica se a aplicação no contêiner foi iniciada com sucesso. É útil para aplicações com inicialização lenta, evitando que as sondas de liveness e readiness matem o contêiner antes que ele esteja pronto.

- **ConfigMap**: Permite externalizar dados de configuração não sensíveis da aplicação. As configurações são armazenadas como pares de chave-valor e podem ser consumidas pelos Pods como variáveis de ambiente, argumentos de linha de comando ou arquivos de configuração.

- **Secret**: É usado para armazenar e gerenciar informações sensíveis, como senhas, tokens de autenticação e chaves de API. Os dados são armazenados em formato codificado (base64) e podem ser disponibilizados aos Pods de forma segura.

## 🎯 Caso de Uso

Este projeto demonstra a implantação de uma aplicação Node.js simples em um cluster Kubernetes (utilizando Minikube). O objetivo é aplicar conceitos fundamentais de orquestração de contêineres, como auto-scaling, gerenciamento de configuração, probes de saúde e roteamento de tráfego externo.

## 📋 Pré-requisitos

Antes de começar, certifique-se de ter as seguintes ferramentas instaladas:

- [Docker](https://www.docker.com/get-started)
- [Minikube](https://minikube.sigs.k8s.io/docs/start/)
- [kubectl](https://kubernetes.io/docs/tasks/tools/install-kubectl/)

## 🚀 Como Executar

### 1. Clone o Repositório

```bash
git clone https://github.com/dviniciusbonin/k8s-studies.git
cd k8s-studies
```

### 2. Subindo a Aplicação

Este script automatiza todo o processo de inicialização do minikube, build da imagem docker e aplicação dos manifestos. Qualquer dúvida, você pode estar verificando o código.

```bash
sh scripts/start.sh
```

### 3. Acessando a Aplicação

Para que o Ingress funcione corretamente com Minikube, é necessário criar um túnel de rede. Abra um novo terminal e execute o comando abaixo. Mantenha este terminal em execução.

```bash
minikube tunnel
```

Este comando irá atribuir um IP externo ao Ingress Controller. Para acessar a aplicação usando o domínio hello-world.example, você precisa mapear este IP no seu arquivo de hosts local.

1.  O IP do túnel será exibido no terminal onde você executou minikube tunnel. Geralmente é 127.0.0.1.
2.  Adicione a seguinte linha ao seu arquivo de hosts:
    macOS/Linux: /etc/hosts
    Windows: C:\Windows\System32\drivers\etc\hosts

```
127.0.0.1 hello-world.example
```

**Nota**: Substitua `127.0.0.1` pelo IP fornecido pelo comando `minikube tunnel`, se for diferente.

3.  Após isso, acesse http://hello-world.example no seu navegador.

### 4. Estressando a Aplicação e Observando o Auto-scaling

Para testar o Horizontal Pod Autoscaler (HPA), vamos gerar uma carga de requisições na aplicação. Isso aumentará o uso de CPU dos Pods, e o HPA irá escalar o número de réplicas automaticamente para lidar com a demanda.

**1. Observe o HPA e os Pods**

Abra um **novo terminal** e execute o comando abaixo para observar o HPA em tempo real. Você verá a métrica de CPU (`TARGETS`) e o número de réplicas (`REPLICAS`).

```bash
kubectl get hpa -w
```

**2. Gere Carga de Requisições**

No mesmo terminal, execute o comando abaixo para gerar uma carga de requisições contínuas na aplicação. Isso irá aumentar o uso de CPU dos Pods e acionar o HPA.

```bash
 sh scripts/stress-test.sh
```

**3. Monitore a Escalabilidade**

Volte ao terminal onde você executou o comando `kubectl get hpa -w`. Você verá o número de réplicas aumentando conforme a carga de trabalho cresce. Quando a carga diminuir, o HPA reduzirá automaticamente o número de réplicas.

**4. Limpeza**

Para parar a geração de carga, pressione `Ctrl+C` no terminal onde você executou o comando ` sh scripts/stress-test...`. O HPA irá então reduzir o número de réplicas conforme a demanda diminui.

**5. Limpando o Ambiente**

Para remover todos os recursos criados no Kubernetes, execute o seguinte comando:

```bash
sh scripts/destroy.sh
```

## 📄 Resumo

Este projeto serviu como um estudo prático e abrangente sobre a orquestração de contêineres com Kubernetes. Através da implantação de uma simples aplicação Node.js, foi possível explorar e aplicar conceitos essenciais como:
Deployments para gerenciamento do ciclo de vida da aplicação.
Services e Ingress para exposição e roteamento de tráfego.
ConfigMaps e Secrets para gerenciamento de configurações e dados sensíveis.
Horizontal Pod Autoscaler (HPA) para escalabilidade automática baseada em carga.
Probes (Liveness e Readiness) para garantir a resiliência e a saúde da aplicação.
O resultado é um ambiente completo e funcional que demonstra um fluxo de trabalho de ponta a ponta, desde a configuração e implantação até o teste de carga e a limpeza dos recursos.

## 📝 Licença

Este projeto está licenciado sob a [MIT License](./LICENSE).

## 👨‍💻 Autor

**Douglas Vinicius Caldas Bonin**

- [GitHub](https://github.com/dviniciusbonin)
- [LinkedIn](https://www.linkedin.com/in/dviniciusbonin)
