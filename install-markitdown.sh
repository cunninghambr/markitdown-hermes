#!/bin/bash
# ============================================================
# MarkItDown Auto - Instalação para Hermes Agent
# ============================================================
# Converte automaticamente PDFs, DOCs, imagens e outros
# arquivos para Markdown antes de processar.
#
# Uso: bash install-markitdown.sh
# ============================================================

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

HERMES_DIR="${HERMES_DIR:-$HOME/.hermes}"
SKILL_DEST="$HERMES_DIR/skills/document-processing/markitdown"

echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}  MarkItDown Auto - Instalação${NC}"
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

# ---------------------------------------------------------
# 1. Instalar MarkItDown
# ---------------------------------------------------------
echo -e "${YELLOW}[1/3] Instalando MarkItDown...${NC}"
if pip install 'markitdown[all]' --quiet 2>/dev/null; then
    echo -e "  ${GREEN}✓${NC} MarkItDown instalado com sucesso"
else
    echo -e "  ${RED}✗${NC} Erro ao instalar MarkItDown"
    echo "  Tente manualmente: pip install 'markitdown[all]'"
    exit 1
fi

# ---------------------------------------------------------
# 2. Instalar a Skill
# ---------------------------------------------------------
echo ""
echo -e "${YELLOW}[2/3] Instalando skill MarkItDown Auto...${NC}"
mkdir -p "$SKILL_DEST"

# Baixar ou criar SKILL.md
if [ -f "./SKILL.md" ]; then
    cp ./SKILL.md "$SKILL_DEST/SKILL.md"
    echo -e "  ${GREEN}✓${NC} Skill copiada de ./SKILL.md"
elif [ -f "$(dirname "$0")/SKILL.md" ]; then
    cp "$(dirname "$0")/SKILL.md" "$SKILL_DEST/SKILL.md"
    echo -e "  ${GREEN}✓${NC} Skill copiada do diretório do script"
else
    # Criar inline se não encontrar o arquivo
    echo -e "  ${YELLOW}!${NC} Criando skill inline..."
    cat > "$SKILL_DEST/SKILL.md" << 'SKILL_EOF'
---
name: MarkItDown Auto
version: 1.0.0
category: document-processing
description: Converte automaticamente documentos para Markdown
priority: critical
---

# MarkItDown Auto

## Regra Principal

QUANDO o usuário anexar/mencionar arquivo PDF/DOCX/XLSX/PPTX/imagem:

1. NÃO use read_file() diretamente
2. PRIMEIRO converta: markitdown /caminho/arquivo.pdf
3. DEPOIS processe o Markdown resultante

## Formatos Suportados

- PDF (.pdf)
- Word (.docx, .doc)
- Excel (.xlsx, .xls)
- PowerPoint (.pptx, .ppt)
- Imagens (.png, .jpg, .jpeg)
- HTML (.html)
- eBooks (.epub)
- E mais 10+ formatos

## Fallback

Se MarkItDown falhar, use read_file() normal e avise o usuário.
SKILL_EOF
    echo -e "  ${GREEN}✓${NC} Skill criada em $SKILL_DEST"
fi

# ---------------------------------------------------------
# 3. Verificar instalação
# ---------------------------------------------------------
echo ""
echo -e "${YELLOW}[3/3] Verificando instalação...${NC}"

if command -v markitdown &>/dev/null; then
    VERSION=$(markitdown --version 2>/dev/null || echo "instalado")
    echo -e "  ${GREEN}✓${NC} MarkItDown CLI: $VERSION"
else
    echo -e "  ${YELLOW}!${NC} MarkItDown CLI não está no PATH (mas funciona via Python)"
fi

if [ -f "$SKILL_DEST/SKILL.md" ]; then
    echo -e "  ${GREEN}✓${NC} Skill instalada: $SKILL_DEST/SKILL.md"
else
    echo -e "  ${RED}✗${NC} Skill não encontrada"
    exit 1
fi

# ---------------------------------------------------------
# Concluído
# ---------------------------------------------------------
echo ""
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}  ✓ Instalação concluída!${NC}"
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo "  O que foi instalado:"
echo "    • MarkItDown CLI + biblioteca Python"
echo "    • Skill 'MarkItDown Auto' no Hermes"
echo ""
echo "  Próximos passos:"
echo "    1. Reinicie o Hermes, ou"
echo "    2. Aguarde a próxima sessão"
echo ""
echo "  Como usar:"
echo "    • Anexe qualquer PDF/DOCX/XLSX na conversa"
echo "    • O Hermes converterá automaticamente para Markdown"
echo "    • Você não precisa fazer nada!"
echo ""
