# thesis-latex

Classe LaTeX configurável para dissertações, projetos, relatórios de estágio e teses. A formatação que depende da instituição fica num **perfil**: nome, cores, capa, margens, letra, nomes dos índices e declaração. Para mudar de instituição basta trocar de perfil. O conteúdo do trabalho não muda.

*English:* a configurable LaTeX class for theses and dissertations. Institution-specific formatting lives in a profile (`profiles/<name>.tex`); the document only sets the work's metadata. Use the `english` class option for English documents.

Perfis incluídos:

| Perfil | Descrição |
|---|---|
| `generic` | Layout neutro, sem declaração. Ponto de partida para novos perfis |
| `upca` | Layout do modelo de trabalhos de mestrado da Universidade Politécnica do Cávado e do Ave. **Não oficial** e **sem logótipo** |

Os perfis de instituições não são oficiais. Confirme as normas em vigor nos serviços académicos e com o orientador.

## Começar

1. Copiar o repositório (*Use this template* no GitHub, ou descarregar o ZIP).
2. Em `config.tex`, escolher o perfil (`\thesisprofile{upca}`) e preencher os dados do trabalho.
3. Escrever o trabalho em `chapters/`, `frontmatter/` e `appendices/`, e as referências em `bibliography/references.bib`.
4. Compilar com `latexmk`.

### Compilar

```bash
latexmk          # pdflatex + biber, as vezes necessárias
latexmk -c       # apagar os ficheiros intermédios
```

Requer TeX Live 2023 ou posterior (ou MiKTeX atualizado), com `biber` e `biblatex-apa`.

Em algumas instalações do TeX Live 2025 em macOS, o `biber` falha com *"extracting arm64 binary with lipo failed"*. O `latexmkrc` chama `scripts/biber.sh`, que contorna esta falha.

**Overleaf:** carregar o ZIP como novo projeto, escolher `main.tex` como documento principal e o compilador pdfLaTeX.

## Opções da classe

```latex
\documentclass[showpending]{thesis-latex}
```

| Opção | Efeito |
|---|---|
| `portuguese` (predefinida), `english` | Língua principal: legendas, capa, títulos, hifenização |
| `showpending` | Mostra as caixas `\pending{...}`. Sem esta opção ficam ocultas e cada uma gera um aviso na compilação |
| opções da classe `report` | Por exemplo `11pt`, `12pt`, `oneside` |

## Dados do trabalho (`config.tex`)

```latex
\thesisprofile{upca}
\thesissetup{
  type       = dissertation,      % dissertation | project | internship | thesis
  title      = {...},  subtitle = {...},
  author     = {...},
  supervisor = {...},  cosupervisor = {...},
  course     = {...},  date = {mês, ano},
}
```

| Chave | Uso |
|---|---|
| `type` | Texto da capa: «Dissertação apresentada», «Projeto apresentado», «Relatório de Estágio apresentado», «Tese apresentada» |
| `title`, `subtitle` | Capa, folha de rosto, declaração, resumo, metadados do PDF |
| `alt title`, `alt subtitle` | Título na segunda língua, por cima do resumo nessa língua |
| `short title` | Cabeçalho das páginas do corpo (vazio para nada) |
| `author` | Capa, declaração, rodapé |
| `supervisor`, `supervisor label` | Nome e rótulo (predefinido: Orientador / Supervisor) |
| `cosupervisor`, `cosupervisor label` | Sem `cosupervisor`, a linha não aparece |
| `degree`, `course` | «… para obtenção do Grau de *degree* em *course*» |
| `date` | Data da capa e da declaração |
| `jury note` | `false` retira a frase sobre as críticas do Júri (versão final) |
| `logo`, `logo on band` | Logótipo da folha de rosto e da capa (sobre a faixa colorida). Sem eles, aparece um marcador |
| `header left`, `header right`, `footer left`, `footer center`, `footer right` | Conteúdo do cabeçalho e do rodapé das páginas do corpo |
| `continuous numbering` | Tabela 1, 2, 3… em vez de 2.1, 2.2… |
| `fixed floats` | Figuras e tabelas exatamente onde são declaradas (`[H]`) |
| `ragged cells` | Texto das células de tabela alinhado à esquerda |
| `list of figures`, `list of tables` | `false` omite o índice correspondente |

As chaves de aparência (cores, letra, margens, capa) também podem ser usadas em `config.tex`, mas devem ficar no perfil. Ver [profiles/README.md](profiles/README.md).

## Comandos

| Comando | Uso |
|---|---|
| `\makecover`, `\maketitlepage` | Capa e folha de rosto |
| `\makedeclaration[opção]` | Declaração definida pelo perfil, com a opção assinalada (no perfil `upca`: `integral`, `parcial`, `nenhuma`) |
| `\thesisfrontmatter`, `\thesismainmatter`, `\thesisbackmatter` | Início de cada parte: numeração das páginas e das secções, cabeçalhos e rodapés |
| `abstract[língua]` + `\keywords{}` | Resumo numa das línguas, com o título do trabalho por cima |
| `dedication`, `abbreviations` + `\abbrev{API}{...}` | Dedicatória e lista de siglas |
| `\thesislists[2]` | Índice, índice de figuras e índice de tabelas |
| `\thesisbibliography` | Referências (APA 7, `biblatex-apa`) |
| `\thesisappendix{I}{Título}{rótulo}` | Anexo «ANEXO I   Título» |
| `\figref{}`, `\tabref{}`, `\appref{}` | «Figura 1», «Tabela 2», «Anexo I» |
| `\en{}`, `\foreign[língua]{}`, `\code{}` | Termos estrangeiros em itálico; identificadores |
| `\pending{}` | Conteúdo por preencher (ver `showpending`) |

Cores do perfil para figuras: `ThesisPrimary`, `ThesisAccent`, `ThesisSoft`.

## Estrutura

```
thesis-latex.cls     classe
profiles/            perfis de instituição
config.tex           dados do trabalho e perfil escolhido
main.tex             ordem das partes do documento
frontmatter/  chapters/  appendices/  bibliography/  images/
scripts/biber.sh     chamada ao biber usada pelo latexmkrc
```

## Contribuir

Perfis de outras instituições são bem-vindos: copiar `profiles/generic.tex`, ajustar e abrir um *pull request* com a fonte das regras (regulamento ou modelo oficial). Não incluir logótipos sem autorização da instituição.

## Licença

A classe (`thesis-latex.cls`) é distribuída nos termos da [LaTeX Project Public License 1.3c](https://www.latex-project.org/lppl/lppl-1-3c/). Os perfis, o documento de exemplo e os restantes ficheiros podem ser usados sem restrições. Ver [LICENSE](LICENSE). Os nomes e logótipos das instituições pertencem às próprias instituições.
