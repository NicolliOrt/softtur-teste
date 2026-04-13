# SoftTur - Teste Técnico

Este repositório contém soluções desenvolvidas para o teste técnico do módulo **SoftTur**.

## Conteúdo do repositório

### 1. Script SQL
Arquivo com schema simplificado e dados fictícios para apoio nas consultas e exercícios:

- `schema-softtur.sql`

Esse script contém:
- criação das tabelas principais
- inserts de dados de exemplo
- consultas SQL usadas para validação
- exemplo de DDL da tabela `tbFinNFSe`

---

### 2. Cálculo de tarifas
Solução em C# para o exercício **TarifaCalculatorService**, contemplando:

- uso de interfaces
- injeção de dependência
- cálculo com `decimal`
- testes unitários com xUnit

#### Regras implementadas
- **Tipo de pessoa**
  - `ADT` = adulto
  - `CHD` = criança
  - `INF` = bebê isento

- **Temporada**
  - `Alta` = acréscimo de 30%
  - `Baixa` = sem alteração
  - `Fora` = desconto de 10%

- **Moeda**
  - `BRL`
  - `USD`
  - `EUR`

- **Desconto por quantidade**
  - até 4 passageiros = 0%
  - de 5 a 9 passageiros = 5%
  - 10 ou mais passageiros = 10%

#### Estrutura
- `TarifaReserva/`
- `TarifaReserva.Tests/`

---

## Tecnologias utilizadas

- SQL Server
- C#
- .NET
- xUnit

---

## Objetivo

Demonstrar conhecimentos em:

- modelagem SQL
- consultas e joins
- design de solução orientada a objetos
- interfaces e injeção de dependência
- testes unitários
- organização de código

---

## Observações

Os dados presentes no script SQL são fictícios e foram utilizados apenas para fins de teste.

---
