# Salário — Projeto COBOL

Programa desenvolvido em COBOL que calcula o salário final de um funcionário com base no salário base e no tempo de empresa. Projeto desenvolvido durante o programa intensivo **Acelera Maker da Montreal**.

---

## 🚀 Funcionalidades

- ✅ Menu com opções de calcular ou sair;
- ✅ Entrada de dados do funcionário (nome, salário base, tempo de empresa);
- ✅ Cálculo do bônus baseado no tempo de empresa;
- ✅ Exibição do resultado formatado com salário base, bônus e o salário final;
- ✅ Loop com `PERFORM UNTIL` (o programa repete até o usuário sair);

---

## 📊 Regras do Bônus

| Tempo de Empresa | Bônus |
|---|---|
| Até 1 ano | 5% |
| De 2 a 5 anos | 10% |
| Acima de 5 anos | 15% |

---

## Estrutura do Programa

```
MAIN-PROCEDURE
├── EXIBE-MENU       → exibe o menu e lê a opção
├── ENTRADA-DADOS    → lê nome, salário base e tempo
├── CALCULA-BONUS    → aplica a regra de bônus com IF
├── CALCULA-SALARIO  → salário final = base + bônus
└── EXIBE-RESULTADO  → exibe todos os dados formatados
```

---

## ⚙️ Como Executar

Uma maneira fácil de rodar o programa é através de um compilador OpenSource:
### Pré-requisitos — Instalar o GnuCOBOL
**Passo 1 —**
Acessa [https://www.arnoldtrembley.com/GnuCOBOL.htm](https://www.arnoldtrembley.com/GnuCOBOL.htm) e baixa a versão mais recente para Windows.

**Passo 2 —**
Extrai o conteúdo do arquivo baixado para:
```
C:\mingw\share\gnucobol
```

**Passo 3 — Configurar variável de ambiente no Windows 11**

Em **Variáveis do sistema** clica em **Path** → **Editar** → **Novo** e Adiciona o caminho:
```
C:\mingw\share\gnucobol\bin
```
---
### Compilar e Rodar

**Clone o repositório:**
```cmd
git clone https://github.com/matheusfsbarreto/projeto-salario-cobol.git
cd projeto-cobol-salario
```

**Compile:**
```cmd
cobc -x SALARIO.CBL -o SALARIO.exe
```

**Execute:**
```cmd
SALARIO.exe
```
---
## 🖥️ Exemplo de Uso

```
================================
   SISTEMA DE SALARIO FINAL
================================
  1 - CALCULAR SALARIO
  2 - SAIR
================================
ESCOLHA UMA OPCAO: 1

--- ENTRADA DE DADOS -----------
NOME DO FUNCIONARIO: MATHEUS BARRETO
SALARIO BASE (SEM VIRGULA): 3000
TEMPO DE EMPRESA (ANOS): 3

================================
   RESULTADO FINAL
================================
FUNCIONARIO : MATHEUS BARRETO
SALARIO BASE: R$ 003000.00
BONUS       : R$ 00300.00
SALARIO FINAL: R$ 003300.00
================================
```

---

## 👤 Autor

**Matheus F S Barreto**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://linkedin.com/in/matheusfsbarreto)

