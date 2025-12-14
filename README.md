# Twitter Consistência

Este projeto implementa dois modelos de consistência em sistemas distribuídos usando **FastAPI** e **Uvicorn**:

- **Consistência Causal** (`causal/servidor.py`)
- **Consistência Eventual** (`eventualidade/servidor.py`)

Cada versão roda em réplicas independentes que se comunicam entre si para manter o feed de posts e replies.

---

## 🚀 Como rodar

### 1. Criar ambiente virtual
```powershell
python -m venv .venv
.\.venv\Scripts\activate
pip install -r requirements.txt


2. Rodar a versão causal
Abrir três terminais diferentes e executar:
python causal\servidor.py 0
python causal\servidor.py 1
python causal\servidor.py 2


- Réplica 0 → porta 8080
- Réplica 1 → porta 8081
- Réplica 2 → porta 8082
3. Rodar a versão eventualidade
Abrir três terminais diferentes e executar:
python eventualidade\servidor.py 0
python eventualidade\servidor.py 1
python eventualidade\servidor.py 2


- Réplica 0 → porta 9090
- Réplica 1 → porta 9091
- Réplica 2 → porta 9092

🧪 Testes:
.\testes\exec.ps1


Exemplo de requisição manual:
Invoke-RestMethod -Uri "http://localhost:8080/post" `
  -Method POST `
  -ContentType "application/json" `
  -Body '{
    "processId": 0,
    "evtId": "p-001",
    "autor": "Breno",
    "texto": "Primeiro post manual",
    "parentEvtId": null
  }'


📊 Resultados esperados
Consistência Causal
- Eventos fora de ordem ficam no buffer.
- Replies só aparecem quando o post pai já foi entregue.
- Relógio vetorial garante ordem consistente entre réplicas.
Consistência Eventualidade
- Eventos são entregues imediatamente, sem buffer.
- Replies podem aparecer antes do post pai.
- Ordem não é garantida, apenas eventual convergência.
