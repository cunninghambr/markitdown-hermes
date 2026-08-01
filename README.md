# 📄 MarkItDown Auto para Hermes Agent

> **Conversão automática de documentos para Markdown**  
> Economize tokens e preserve estrutura ao processar PDFs, DOCX, XLSX, imagens e mais.

---

## 🎯 O Que Faz

O **MarkItDown Auto** é uma skill que converte automaticamente documentos para Markdown **antes** de processar. Você anexa um PDF, e o Hermes converte transparentemente para texto estruturado.

**Benefícios:**

| Benefício | Descrição |
|---|---|
| 💰 **Economia de tokens** | Markdown é mais compacto que binário/texto bruto |
| 📐 **Preserva estrutura** | Mantém headings, tabelas, listas, links |
| 🔄 **Automático** | Não precisa pedir pra converter — acontece sozinho |
| 📦 **Universal** | Suporta 15+ formatos de arquivo |
| 🖼️ **OCR incluso** | Extrai texto de imagens automaticamente |

---

## 📦 Formatos Suportados

| Categoria | Extensões |
|---|---|
| **Documentos** | `.pdf`, `.docx`, `.doc`, `.pptx`, `.ppt` |
| **Planilhas** | `.xlsx`, `.xls`, `.csv` |
| **Imagens** | `.png`, `.jpg`, `.jpeg`, `.gif`, `.bmp` |
| **Web** | `.html`, `.htm` |
| **eBooks** | `.epub` |
| **Áudio** | `.mp3`, `.wav`, `.m4a` (transcrição) |
| **Dados** | `.json`, `.xml`, `.zip` |

---

## ⚡ Instalação Rápida

### Opção 1: Script automático

```bash
# Clone ou baixe os arquivos
git clone https://github.com/seu-usuario/markitdown-hermes.git
cd markitdown-hermes

# Execute o instalador
bash install-markitdown.sh
```

### Opção 2: Manual

```bash
# 1. Instale o MarkItDown
pip install 'markitdown[all]'

# 2. Crie o diretório da skill
mkdir -p ~/.hermes/skills/document-processing/markitdown

# 3. Copie a skill
cp SKILL.md ~/.hermes/skills/document-processing/markitdown/

# 4. Reinicie o Hermes (ou aguarde a próxima sessão)
```

---

## 🚀 Como Usar

**Você não precisa fazer nada especial!**

### Exemplo 1: Anexar PDF

```
Você: [anexa relatorio.pdf]
Hermes: [converte automaticamente para Markdown e processa]
```

### Exemplo 2: Mencionar arquivo

```
Você: "Lê o documento /home/user/contrato.docx"
Hermes: [detecta .docx, converte, processa]
```

### Exemplo 3: URL de documento

```
Você: "Analisa esse PDF: https://site.com/manual.pdf"
Hermes: [baixa, converte, processa]
```

### Exemplo 4: Imagem com texto

```
Você: [anexa captura.png]
Hermes: [executa OCR, extrai texto, processa]
```

---

## 🔧 Requisitos

| Requisito | Versão |
|---|---|
| Python | 3.10 ou superior |
| Hermes Agent | v0.15.1 ou superior |
| markitdown | instalado via pip |

---

## 📥 Arquivos do Repositório

```
markitdown-hermes/
├── README.md              # Este guia
├── SKILL.md               # Skill para copiar ao Hermes
├── install-markitdown.sh  # Script de instalação automática
└── examples/              # Exemplos de uso
    ├── exemplo-pdf.md
    └── exemplo-docx.md
```

---

## ❓ Perguntas Frequentes

### O MarkItDown funciona offline?

Sim! Após instalar, funciona 100% local. Não envia seus arquivos para nenhum servidor.

### Precisa de GPU para OCR?

Não. O MarkItDown usa OCR leve que funciona em CPU. No Hermes sem GPU, funciona normalmente.

### E se o MarkItDown falhar?

A skill tem **fallback automático**. Se falhar, o Hermes usa o método normal (`read_file`) e avisa você.

### Funciona com arquivos protegidos por senha?

PDFs com senha precisam ser desbloqueados antes. O MarkItDown não abre PDFs criptografados.

### Posso usar em outros agentes (Claude Code, Codex)?

A biblioteca `markitdown` funciona em qualquer Python. A skill é específica para Hermes Agent, mas o conceito se adapta.

---

## 🐛 Troubleshooting

| Problema | Solução |
|---|---|
| `markitdown: command not found` | `pip install 'markitdown[all]'` |
| PDF retorna vazio | Pode ser PDF-imagem → OCR é usado automaticamente |
| Erro em DOCX/XLSX | Arquivo pode estar corrompido → tente abrir no Office |
| Imagem não extrai texto | Verifique se tem texto (não é só uma foto) |
| Áudio sem transcrição | Instale `ffmpeg`: `apt install ffmpeg` |

---

## 📊 Comparação de Tokens

| Tipo de arquivo | Sem MarkItDown | Com MarkItDown | Economia |
|---|---|---|---|
| PDF 10 páginas | ~15.000 tokens | ~4.000 tokens | **73%** |
| DOCX 5 páginas | ~8.000 tokens | ~2.500 tokens | **69%** |
| XLSX 3 abas | ~6.000 tokens | ~1.800 tokens | **70%** |
| Imagem com texto | ~2.000 tokens | ~500 tokens | **75%** |

*Valores aproximados. Economia real varia conforme conteúdo.*

---

## 🤝 Contribuindo

Encontrou um bug? Tem uma sugestão?

1. Abra uma issue no GitHub
2. Faça um fork e envie um PR
3. Compartilhe com a comunidade Hermes!

---

## 📜 Licença

- **MarkItDown**: MIT License (Microsoft)
- **Esta skill**: MIT License

---

## 🔗 Links

- [MarkItDown no GitHub](https://github.com/microsoft/markitdown) - Projeto original da Microsoft
- [Hermes Agent](https://github.com/NousResearch/hermes-agent) - O agente de IA
- [Awesome Hermes Agent](https://github.com/0xNyk/awesome-hermes-agent) - Lista de skills e plugins

---

> **Dica:** Combine esta skill com outras de eficiência como `token-efficiency` e `skill-slimming-strategy` para máxima economia!
