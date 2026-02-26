# Inventário TI — LCM v2.0

Sistema de gestão de ativos de TI desenvolvido com React + TypeScript + Tailwind CSS.

## 🚀 Como rodar

### Pré-requisitos
- Node.js 18+
- npm

### Instalação
```bash
npm install
npm run dev
```

O sistema estará disponível em `http://localhost:3000`

### Alternativa — Google AI Studio
Este projeto é compatível com o Google AI Studio. Basta abrir o `index.html` no studio.

---

## ✨ Novidades da v2.0

### Persistência de dados
- Todos os dados são salvos automaticamente no **localStorage** do navegador
- Nenhuma informação é perdida ao recarregar a página
- Reset disponível em Configurações

### Sistema de Alertas inteligente
- Contratos expirando em até 60 dias → alerta automático
- Licenças com validade próxima → notificação
- Garantias de equipamentos expirando → aviso
- Ícone de sino no header com contagem em tempo real

### Módulo de Licenças melhorado
- Campo **Nome do Software** (Microsoft Office, Adobe, etc.)
- Campo **Publisher/Fabricante**
- **Tipo de licença**: Assinatura, Perpétua, OEM, Open Source, Trial
- **Número de assentos** (seats)
- **Data de validade** com alertas automáticos
- **Custo** da licença

### Histórico de Manutenção universal
- Computadores, impressoras E servidores possuem histórico
- Registro com data, descrição, técnico e custo
- Acesso via botão de chave inglesa em cada ativo

### Dashboard com dados reais
- Gráfico "Ativos por Setor" com dados calculados dinamicamente
- Gráfico de pizza mostrando status dos ativos
- Resumo financeiro: contratos vigentes, custo em licenças
- Alertas urgentes em destaque

### Exportação CSV
- Computadores, licenças e contratos podem ser exportados em .CSV
- Compatível com Excel e Google Sheets

### Módulo de Contratos melhorado
- Campo de **contato** do fornecedor (nome + e-mail)
- Resumo financeiro com total vigente vs geral
- Highlight visual em contratos prestes a expirar

### Status expandido
- Agora com 3 estados: **Ativo**, **Manutenção**, **Inativo**
- Aplicado em computadores, impressoras e servidores

### Dark Mode persistente
- Toggle nas configurações
- Preferência salva no localStorage

### Filtros locais
- Filtro por status e busca local em Computadores
- Busca global no header filtra todos os módulos

---

## 📁 Estrutura

```
src/
├── components/
│   ├── Sidebar.tsx
│   ├── Header.tsx
│   ├── Dashboard.tsx
│   ├── ComputerList.tsx
│   ├── PrinterList.tsx
│   ├── LicenseList.tsx
│   ├── ContractList.tsx
│   ├── ServerList.tsx
│   ├── MaintenanceModal.tsx
│   └── Settings.tsx
├── services/
│   └── mockData.ts
├── hooks/
│   └── useStorage.ts
├── types.ts
├── App.tsx
└── index.tsx
```
