# Perfis de instituição

Um perfil é um ficheiro `profiles/<nome>.tex` carregado com `\thesisprofile{<nome>}`. Também pode estar noutro sítio do caminho do TeX, com o nome `thesis-profile-<nome>.tex`. Contém só chaves de `\thesissetup`, strings `\thesisstring` e, se a instituição a exigir, a declaração.

## Chaves de aparência

| Chave | Valores | Predefinição |
|---|---|---|
| `institution`, `institution short` | texto | `Institution`, vazio |
| `degree` | texto, por ex. `Mestre`, `Doutor` | `Mestre` |
| `primary color`, `accent color`, `soft color` | código HTML sem `#` | preto, preto, cinzento claro |
| `fonts` | `times` (Times + Helvetica), `lmodern`, `none` (carregar a letra no documento) | `lmodern` |
| `heading font` | por ex. `\sffamily`, `\rmfamily` | `\sffamily` |
| `uppercase headings` | `true`, `false` | `true` |
| `geometry` | opções do pacote `geometry` | 3 / 2,5 / 3,5 / 3 cm |
| `cover geometry` | margens da capa e da folha de rosto | esq. 6,5 cm, dir. 3,25 cm, inf. 4 cm |
| `cover band` | `true`: faixa com a cor primária no topo da capa | `false` |
| `cover band height` | comprimento | `6.28cm` |
| `logo height` | comprimento | `1.9cm` |

## Strings

Cada texto fixo tem uma versão em português e outra em inglês, e pode ser redefinido com `\thesisstring{chave}{português}{inglês}`:

| Chave | Português (predefinido) |
|---|---|
| `submitted-to` | à |
| `degree-phrase`, `degree-in` | para obtenção do Grau de, em |
| `type-dissertation`, `type-project`, `type-internship`, `type-thesis` | Dissertação apresentada, … |
| `jury-note` | Este trabalho não inclui as críticas e sugestões feitas pelo Júri. |
| `contents`, `lof`, `lot` | Índice, Lista de Figuras, Lista de Tabelas |
| `bibliography` | Referências |
| `appendix` | Anexo |
| `abbreviations`, `dedication`, `keywords` | Lista de Abreviaturas e Siglas, Dedicatória, Palavras-chave: |
| `supervisor`, `cosupervisor` | Orientador, Coorientador |
| `decl-title`, `decl-name`, `decl-title-field`, `decl-subtitle`, `decl-year`, `decl-course`, `decl-signature` | Declaração, Nome, Título, Subtítulo, Ano de conclusão, Curso, Assinatura |
| `pending` | Pendente: |

## Declaração

`\thesisdeclaration{...}` define o texto que `\makedeclaration[opção]` coloca entre os dados do trabalho e as linhas de data e assinatura. As opções escrevem-se assim:

```latex
\thesisdeclaration{%
  Texto introdutório.
  \begin{declarationoptions}
    \declarationoption{a}{Primeira opção}
    \declarationoption{b}{Segunda opção}
  \end{declarationoptions}}
```

Com `\makedeclaration[b]`, a segunda opção aparece assinalada. Sem declaração no perfil, `\makedeclaration` não faz nada e gera um aviso.

## Perfis incluídos

- `generic.tex`: todas as chaves comentadas; copiar para criar um perfil novo.
- `upca.tex`: Universidade Politécnica do Cávado e do Ave. Medidas, letras e textos do modelo de trabalhos de mestrado do IPCA/UPCA (margens, capa com faixa verde, Times e Helvetica, títulos em maiúsculas, declaração de reprodução). Não inclui o logótipo.
