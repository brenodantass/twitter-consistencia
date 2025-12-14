
# Testes de Consistência Causal

# Teste 1: criar post em réplica 1 (autor Breno)
Invoke-RestMethod -Uri "http://localhost:8081/post" `
  -Method POST `
  -ContentType "application/json" `
  -Body '{
    "processId": 1,
    "evtId": "p-101",
    "autor": "Breno",
    "texto": "Primeiro post de teste",
    "parentEvtId": null
  }'

# Teste 2: criar reply em réplica 0 (autor Ana)
Invoke-RestMethod -Uri "http://localhost:8080/post" `
  -Method POST `
  -ContentType "application/json" `
  -Body '{
    "processId": 0,
    "evtId": "r-101",
    "autor": "Ana",
    "texto": "Comentando o post do Breno",
    "parentEvtId": "p-101"
  }'

# Teste 3: criar outro post em réplica 2 (autor João)
Invoke-RestMethod -Uri "http://localhost:8082/post" `
  -Method POST `
  -ContentType "application/json" `
  -Body '{
    "processId": 2,
    "evtId": "p-202",
    "autor": "João",
    "texto": "Post independente",
    "parentEvtId": null
  }'

# ================================
# Testes de Consistência Eventual
# ================================

# Teste 4: criar reply em réplica 1 (autor Maria)
Invoke-RestMethod -Uri "http://localhost:9090/post" `
  -Method POST `
  -ContentType "application/json" `
  -Body '{
    "processId": 1,
    "evtId": "r-202",
    "autor": "Maria",
    "texto": "Comentando o post do João",
    "parentEvtId": "p-202"
  }'

# Teste 5: criar reply em réplica 2 (autor Carlos)
Invoke-RestMethod -Uri "http://localhost:9091/post" `
  -Method POST `
  -ContentType "application/json" `
  -Body '{
    "processId": 2,
    "evtId": "r-303",
    "autor": "Carlos",
    "texto": "Outro comentário no post do João",
    "parentEvtId": "p-202"
  }'

# Teste 6: criar reply em réplica 0 (autor Ana)
Invoke-RestMethod -Uri "http://localhost:9092/post" `
  -Method POST `
  -ContentType "application/json" `
  -Body '{
    "processId": 0,
    "evtId": "r-404",
    "autor": "Ana",
    "texto": "Comentando novamente o post do João",
    "parentEvtId": "p-202"
  }'