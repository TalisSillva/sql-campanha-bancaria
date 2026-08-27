# Análise de Campanha de Marketing Bancário (SQL)

Este projeto consiste em uma análise exploratória de dados via SQL sobre uma campanha de marketing bancário de adesão a depósitos a prazo.

---

## Perguntas de Negócio e Resultados

### 1. Sanity Check (Validação de Dados)

* **Pergunta**: Verificar campos com valor `"unknown"` (`job`, `contact`, `education`, `poutcome`) e separar amostra para análise manual.
* **Consulta SQL**: [`Resolução 1/01_sanity_check.sql`](<Resolução%201/01_sanity_check.sql>)
* **Resultado**: Separação executada via SQL para validação e auditoria dos dados.

---

### 2. Volume de Clientes e Taxa de Sucesso

* **Pergunta**: Quantos clientes a campanha obteve e qual o percentual geral?
* **Consulta SQL**: [`Resolução 2/02_taxa_conversao.sql`](<Resolução%202/02_taxa_conversao.sql>)
* **Resultado**: A campanha obteve **521 adesões**, representando uma taxa de conversão/sucesso de **11,52%** sobre o total de 4.521 clientes contatados.

---

### 3. Perfil de Capital dos Clientes

* **Pergunta**: Conseguimos atingir clientes com maior saldo (*balance*)?
* **Consulta SQL**: [`Resolução 3/03_analise_balance.sql`](<Resolução%203/03_analise_balance.sql>)
* **Resultado**: **Sim**. Clientes que aderiram ao produto possuem um saldo médio consideravelmente superior em relação aos não assinantes.

---

### 4. Sucesso por Meio de Contato

* **Pergunta**: A taxa de sucesso muda dependendo do meio de contato (celular, telefone, desconhecido)?
* **Consulta SQL**: [`Resolução 4/04_contato_conversao.sql`](<Resolução%204/04_contato_conversao.sql>)
* **Resultado**: A principal diferença está na conversão das chamadas cujo meio de contato é desconhecido (`unknown`), apresentando taxas significativamente menores.

---

### 5. Padrão Demográfico (Idade, Habitação, Estado Civil)

* **Pergunta**: Como esses fatores diferem entre assinantes x não-assinantes?
* **Consulta SQL**: [`Resolução 5/05_analise_demografica.sql`](<Resolução%205/05_analise_demografica.sql>)
* **Resultado**:
  * **Idade média**: 40 anos (Não-assinantes) vs. 42 anos (Assinantes).
  * **Casa própria (`housing`)**: 50% (Não-assinantes) vs. 42% (Assinantes).
  * **Estado civil**: O grupo de casados apresentou a menor taxa de conversão proporcional.

---

## Tecnologias Utilizadas

* **SQL** (Consultas exploratórias, agregações `COUNT`, `AVG`, `SUM`, filtros `WHERE` e condicionais `CASE WHEN`)
* **Base de Dados**: *Bank Marketing Dataset* (localizado na pasta [`bank/`](bank/))
