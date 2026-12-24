%% thesis-latex.cls — configurable class for theses, dissertations and project reports
%%
%% Copyright (C) 2026 Filipe Vilas-Boas
%% This work may be distributed and/or modified under the conditions of the LaTeX Project
%% Public License, version 1.3c or later (https://www.latex-project.org/lppl.txt).
%%
%% Everything that depends on the institution (name, colours, cover, margins, fonts,
%% declaration, names of the lists) is set with \thesissetup{...}, usually through an
%% institution profile loaded with \thesisprofile{<name>} (file profiles/<name>.tex).
%%
%% Class options:
%%   english | portuguese (default)   main language of the document
%%   showpending                       show \pending{...} boxes (otherwise hidden, with a warning)
%%   any option of the standard report class (11pt, 12pt, oneside, ...)
\NeedsTeXFormat{LaTeX2e}[2022/06/01]
\ProvidesClass{thesis-latex}[2026/12/24 v0.2.0 Configurable thesis class]

%% ---------------------------------------------------------------------------
%% Options and base class
%% ---------------------------------------------------------------------------
\def\thesis@lang{portuguese}
\def\thesis@otherlang{english}
\newif\ifthesis@showpending
\DeclareOption{english}{\def\thesis@lang{english}\def\thesis@otherlang{portuguese}}
\DeclareOption{portuguese}{\def\thesis@lang{portuguese}\def\thesis@otherlang{english}}
\DeclareOption{showpending}{\thesis@showpendingtrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{report}}
\ProcessOptions\relax
\LoadClass[10pt,a4paper,twoside]{report}

%% ---------------------------------------------------------------------------
%% Packages
%% ---------------------------------------------------------------------------
\RequirePackage[T1]{fontenc}
\RequirePackage[\thesis@otherlang,main=\thesis@lang]{babel}
\RequirePackage{etoolbox}
\RequirePackage{pgfkeys}
\RequirePackage{geometry}
\RequirePackage[dvipsnames,table]{xcolor}
\RequirePackage{graphicx}
\RequirePackage{amsmath,amssymb}
\RequirePackage{setspace}
\ifdefstring{\thesis@lang}{portuguese}{\RequirePackage{indentfirst}}{}
\RequirePackage{textcase}
\RequirePackage{titlesec}
\RequirePackage{titletoc}
\RequirePackage{fancyhdr}
\RequirePackage{enumitem}
\RequirePackage{caption}
\RequirePackage{float}
\RequirePackage{booktabs}
\RequirePackage{tabularx}
\RequirePackage{longtable}
\RequirePackage{xltabular}
\RequirePackage{multirow}
\RequirePackage{ragged2e}
\RequirePackage{pdfpages}
\RequirePackage{tikz}
\usetikzlibrary{positioning,arrows.meta,fit,backgrounds}
\RequirePackage{csquotes}
\RequirePackage[backend=biber,style=apa,sorting=nyt]{biblatex}
\DeclareLanguageMapping{portuguese}{portuguese-apa}
\RequirePackage{microtype}

\graphicspath{{images/}}

%% ---------------------------------------------------------------------------
%% Localised strings: \thesisstring{key}{Portuguese}{English}
%% Profiles may redefine any of them.
%% ---------------------------------------------------------------------------
\newcommand{\thesisstring}[3]{%
  \@namedef{thesis@s@#1@portuguese}{#2}%
  \@namedef{thesis@s@#1@english}{#3}}
% string in the main language / in the current language
\newcommand{\thesis@s}[1]{\@nameuse{thesis@s@#1@\thesis@lang}}
\newcommand{\thesis@sc}[1]{%
  \ifcsname thesis@s@#1@\languagename\endcsname
    \@nameuse{thesis@s@#1@\languagename}\else\thesis@s{#1}\fi}

\thesisstring{supervisor}{Orientador}{Supervisor}
\thesisstring{cosupervisor}{Coorientador}{Co-supervisor}
\thesisstring{type-dissertation}{Dissertação apresentada}{Dissertation submitted}
\thesisstring{type-project}{Projeto apresentado}{Project submitted}
\thesisstring{type-internship}{Relatório de Estágio apresentado}{Internship report submitted}
\thesisstring{type-thesis}{Tese apresentada}{Thesis submitted}
\thesisstring{submitted-to}{à}{to}   % «… apresentada à …»; a profile may use {ao}{to}
\thesisstring{degree-phrase}{para obtenção do Grau de}{in partial fulfilment of the requirements for the degree of}
\thesisstring{degree-in}{em}{in}
\thesisstring{jury-note}{Este trabalho não inclui as críticas e sugestões feitas pelo Júri.}%
  {This work does not include the comments and suggestions made by the Jury.}
\thesisstring{keywords}{Palavras-chave:}{Keywords:}
\thesisstring{dedication}{Dedicatória}{Dedication}
\thesisstring{abbreviations}{Lista de Abreviaturas e Siglas}{List of Abbreviations and Acronyms}
\thesisstring{contents}{Índice}{Contents}
\thesisstring{lof}{Lista de Figuras}{List of Figures}
\thesisstring{lot}{Lista de Tabelas}{List of Tables}
\thesisstring{bibliography}{Referências}{References}
\thesisstring{appendix}{Anexo}{Appendix}
\thesisstring{pending}{Pendente:}{To do:}
\thesisstring{decl-title}{Declaração}{Declaration}
\thesisstring{decl-name}{Nome}{Name}
\thesisstring{decl-title-field}{Título}{Title}
\thesisstring{decl-subtitle}{Subtítulo}{Subtitle}
\thesisstring{decl-year}{Ano de conclusão}{Year of completion}
\thesisstring{decl-course}{Curso}{Degree programme}
\thesisstring{decl-signature}{Assinatura}{Signature}

% Names of the lists follow the strings above
\newcommand{\thesis@captions}{%
  \renewcommand{\contentsname}{\thesis@sc{contents}}%
  \renewcommand{\listfigurename}{\thesis@sc{lof}}%
  \renewcommand{\listtablename}{\thesis@sc{lot}}}
\expandafter\addto\csname captions\thesis@lang\endcsname{\thesis@captions}
\expandafter\addto\csname captions\thesis@otherlang\endcsname{\thesis@captions}

%% ---------------------------------------------------------------------------
%% Keys
%% ---------------------------------------------------------------------------
\newif\ifthesis@band
\newif\ifthesis@upper
\newif\ifthesis@jurynote
\newif\ifthesis@lof
\newif\ifthesis@lot
\colorlet{ThesisPrimary}{black}
\colorlet{ThesisAccent}{black}
\colorlet{ThesisSoft}{black!5}

\pgfkeys{/thesis/.is family, /thesis,
  % --- work ---
  type/.store in=\thesis@type,
  title/.store in=\thesis@title,
  subtitle/.store in=\thesis@subtitle,
  alt title/.store in=\thesis@alttitle,
  alt subtitle/.store in=\thesis@altsubtitle,
  short title/.store in=\thesis@shorttitle,
  author/.store in=\thesis@author,
  supervisor/.store in=\thesis@supervisor,
  supervisor label/.store in=\thesis@supervisorlabel,
  cosupervisor/.store in=\thesis@cosupervisor,
  cosupervisor label/.store in=\thesis@cosupervisorlabel,
  degree/.store in=\thesis@degree,
  course/.store in=\thesis@course,
  date/.store in=\thesis@date,
  jury note/.is if=thesis@jurynote,
  % --- institution ---
  institution/.store in=\thesis@institution,
  institution short/.store in=\thesis@institutionshort,
  logo/.store in=\thesis@logo,
  logo on band/.store in=\thesis@logoband,
  logo height/.store in=\thesis@logoheight,
  % --- appearance ---
  primary color/.code={\definecolor{ThesisPrimary}{HTML}{#1}},
  accent color/.code={\definecolor{ThesisAccent}{HTML}{#1}},
  soft color/.code={\definecolor{ThesisSoft}{HTML}{#1}},
  fonts/.store in=\thesis@fonts,
  heading font/.store in=\thesis@headfont,
  uppercase headings/.is if=thesis@upper,
  geometry/.code={\geometry{#1}},
  cover geometry/.store in=\thesis@covergeometry,
  cover band/.is if=thesis@band,
  cover band height/.store in=\thesis@bandheight,
  % --- page styles: header and footer of the main matter ---
  header left/.store in=\thesis@hl,
  header right/.store in=\thesis@hr,
  footer left/.store in=\thesis@fl,
  footer center/.store in=\thesis@fc,
  footer right/.store in=\thesis@fr,
  % --- floats and lists ---
  continuous numbering/.code={\ifstrequal{#1}{true}{%
      \counterwithout{figure}{chapter}\counterwithout{table}{chapter}%
      \counterwithout{equation}{chapter}}{}},
  continuous numbering/.default=true,
  fixed floats/.code={\ifstrequal{#1}{true}{%
      \floatplacement{figure}{H}\floatplacement{table}{H}\raggedbottom}{}},
  fixed floats/.default=true,
  ragged cells/.code={\ifstrequal{#1}{true}{\thesis@raggedcells}{}},
  ragged cells/.default=true,
  list of figures/.is if=thesis@lof,
  list of tables/.is if=thesis@lot,
}
% blank lines between keys are allowed (they are removed before the keys are read)
\newcommand{\thesis@setkeys}[1]{\pgfkeys{/thesis,#1}}
\ExplSyntaxOn
\cs_new_protected:Npn \thesissetup #1
  {
    \tl_set:Nn \l_tmpa_tl {#1}
    \tl_replace_all:Nnn \l_tmpa_tl { \par } { }
    \exp_args:NV \thesis@setkeys \l_tmpa_tl
  }
\ExplSyntaxOff

% Profiles: profiles/<name>.tex next to the document, or anywhere in the TeX path
\newcommand{\thesisprofile}[1]{%
  \IfFileExists{profiles/#1.tex}{\input{profiles/#1.tex}}{%
    \IfFileExists{thesis-profile-#1.tex}{\input{thesis-profile-#1.tex}}{%
      \ClassError{thesis-latex}{Profile `#1' not found}{Expected profiles/#1.tex}}}}

% Declaration body, defined by the profile
\newcommand{\thesis@declbody}{}
\newcommand{\thesisdeclaration}[1]{\long\def\thesis@declbody{#1}}

% Defaults: a neutral layout; profiles change what they need
\thesissetup{
  type=dissertation, title={Title}, subtitle={}, alt title={}, alt subtitle={},
  short title={}, author={Author}, supervisor={Supervisor},
  supervisor label={\thesis@s{supervisor}}, cosupervisor={},
  cosupervisor label={\thesis@s{cosupervisor}}, degree={Mestre}, course={Course},
  date={\today}, jury note=true,
  institution={Institution}, institution short={},
  logo={}, logo on band={}, logo height=1.9cm,
  fonts=lmodern, heading font=\sffamily, uppercase headings=true,
  geometry={left=3cm,right=2.5cm,top=3.5cm,bottom=3cm},
  cover geometry={left=6.5cm,right=3.25cm,bottom=4cm},
  cover band=false, cover band height=6.28cm,
  header left={\thesis@shorttitle}, header right={\nouppercase{\leftmark}},
  footer left={\thesis@author}, footer center={\thesis@institutionshort}, footer right={\thepage},
  list of figures=true, list of tables=true,
}

% Fonts are loaded at the end of the preamble, after the profile has chosen them
\AtEndPreamble{%
  \ifdefstring{\thesis@fonts}{times}{%
    \RequirePackage{mathptmx}\renewcommand{\rmdefault}{ptm}%
    \RequirePackage[scaled=0.95]{helvet}}{}%
  \ifdefstring{\thesis@fonts}{lmodern}{\RequirePackage{lmodern}}{}%
  \ifdefstring{\thesis@lang}{portuguese}{\RequirePackage{icomma}}{}}

%% ---------------------------------------------------------------------------
%% Headings
%% ---------------------------------------------------------------------------
\newcommand{\thesis@case}[1]{\ifthesis@upper\MakeTextUppercase{#1}\else#1\fi}
\newcommand{\thesis@hf}{\normalfont\thesis@headfont}

\titleformat{\chapter}[hang]{\thesis@hf\bfseries\large}{\thechapter.}{0.65em}{\thesis@case}
\titlespacing*{\chapter}{0pt}{8pt}{10pt}
\titleformat{\section}[hang]{\thesis@hf\bfseries\normalsize}{\thesection}{1em}{\thesis@case}
\titleformat{\subsection}[hang]{\thesis@hf\normalsize}{\thesubsection}{1em}{\thesis@case}
\titleformat{\subsubsection}[hang]{\thesis@hf\bfseries\normalsize}{\thesubsubsection}{1em}{}
\titleformat{\paragraph}[hang]{\normalfont\bfseries\normalsize}{\theparagraph}{1em}{}
\titlespacing*{\paragraph}{0pt}{2.5ex plus 1ex minus .25ex}{1.25ex plus .25ex}

%% ---------------------------------------------------------------------------
%% Table of contents and lists (titletoc)
%% ---------------------------------------------------------------------------
\renewcommand{\@pnumwidth}{2.5em}   % room for roman page numbers such as XVIII
\contentsmargin{2.5em}
\newcommand{\thesis@dots}{\titlerule*[0.6em]{.}}
\titlecontents{chapter}[1.5em]{\addvspace{0.1cm}\small}
  {\contentslabel{1.5em}\thesis@case}{\hspace*{-1.5em}\thesis@case}
  {\thesis@dots\bfseries\contentspage}
\titlecontents{section}[3.8em]{\footnotesize\bfseries}
  {\contentslabel{2.3em}\thesis@case}{\thesis@case}{\mdseries\thesis@dots\contentspage}
\titlecontents{subsection}[7em]{\footnotesize}
  {\contentslabel{3.2em}\thesis@case}{\thesis@case}{\thesis@dots\contentspage}
\titlecontents{subsubsection}[11.1em]{\footnotesize\bfseries}
  {\contentslabel{4.1em}}{}{\mdseries\thesis@dots\contentspage}
\titlecontents{figure}[3.8em]{\small}{\contentslabel{2.3em}}{}{\thesis@dots\contentspage}
\titlecontents{table}[3.8em]{\small}{\contentslabel{2.3em}}{}{\thesis@dots\contentspage}
% no extra space between chapters in the lists of figures and tables
\patchcmd{\@chapter}{\addtocontents{lof}{\protect\addvspace{10\p@}}}{}{}{}
\patchcmd{\@chapter}{\addtocontents{lot}{\protect\addvspace{10\p@}}}{}{}{}

% \thesislists[depth]: contents, list of figures, list of tables, each listed in the contents
\newcommand{\thesis@listentry}[1]{\cleardoublepage\phantomsection\addcontentsline{toc}{chapter}{#1}}
\newcommand{\thesislists}[1][2]{%
  \setcounter{tocdepth}{#1}%
  \thesis@listentry{\contentsname}\tableofcontents
  \ifthesis@lof\thesis@listentry{\listfigurename}\listoffigures\fi
  \ifthesis@lot\thesis@listentry{\listtablename}\listoftables\fi
  \cleardoublepage}

%% ---------------------------------------------------------------------------
%% Floats, tables and lists
%% ---------------------------------------------------------------------------
\captionsetup{font=small,labelfont=bf,labelsep=endash}
\captionsetup[table]{position=top,skip=6pt}
\newcolumntype{L}{>{\RaggedRight\arraybackslash}X}
\newcolumntype{C}{>{\centering\arraybackslash}X}
\setlist{itemsep=2pt,topsep=4pt}
\newcommand{\thesis@raggedcells}{%
  \def\thesis@rc{\apptocmd{\@arrayparboxrestore}{\RaggedRight\arraybackslash}{}{}}%
  \AtBeginEnvironment{table}{\thesis@rc}%
  \AtBeginEnvironment{longtable}{\thesis@rc}%
  \AtBeginEnvironment{xltabular}{\thesis@rc}}

%% ---------------------------------------------------------------------------
%% Page styles
%%   front matter: page number centred
%%   main matter:  header and footer with rules (keys header ..., footer ...)
%%   chapter openings in the main matter: footer only
%% ---------------------------------------------------------------------------
\setlength{\headheight}{13pt}
\newcommand{\thesis@hffont}{\normalfont\small}
\renewcommand{\chaptermark}[1]{\markboth{\ifnum\c@secnumdepth>\m@ne\thechapter.\ \fi#1}{}}
\renewcommand{\sectionmark}[1]{}
\newcommand{\thesis@footer}{%
  \fancyfoot[L]{\thesis@hffont\thesis@fl}%
  \fancyfoot[C]{\thesis@hffont\thesis@fc}%
  \fancyfoot[R]{\thesis@hffont\thesis@fr}%
  \renewcommand{\footrulewidth}{0.4pt}}
\fancypagestyle{thesis-front}{\fancyhf{}\fancyfoot[C]{\thesis@hffont\thepage}%
  \renewcommand{\headrulewidth}{0pt}\renewcommand{\footrulewidth}{0pt}}
\fancypagestyle{thesis-opening}{\fancyhf{}\thesis@footer\renewcommand{\headrulewidth}{0pt}}
\fancypagestyle{thesis-main}{\fancyhf{}%
  \fancyhead[L]{\thesis@hffont\thesis@hl}%
  \fancyhead[R]{\thesis@hffont\thesis@hr}%
  \renewcommand{\headrulewidth}{0.4pt}\thesis@footer}

% Blank left-hand pages take the plain style of the part they belong to
\renewcommand{\cleardoublepage}{\clearpage
  \if@twoside\ifodd\c@page\else\null\thispagestyle{plain}\clearpage\fi\fi}

%% ---------------------------------------------------------------------------
%% Parts of the document
%% ---------------------------------------------------------------------------
\AtBeginDocument{\onehalfspacing\pagenumbering{gobble}\setcounter{secnumdepth}{-1}}
\newcommand{\thesisfrontmatter}{\cleardoublepage\pagenumbering{Roman}%
  \setcounter{secnumdepth}{-1}%
  \fancypagestyle{plain}{\fancyhf{}\fancyfoot[C]{\thesis@hffont\thepage}%
    \renewcommand{\headrulewidth}{0pt}\renewcommand{\footrulewidth}{0pt}}%
  \pagestyle{thesis-front}}
\newcommand{\thesismainmatter}{\cleardoublepage\pagenumbering{arabic}%
  \setcounter{secnumdepth}{3}%
  \fancypagestyle{plain}{\fancyhf{}\thesis@footer\renewcommand{\headrulewidth}{0pt}}%
  \pagestyle{thesis-main}\markboth{}{}}
\newcommand{\thesisbackmatter}{\cleardoublepage\setcounter{secnumdepth}{-1}}

%% ---------------------------------------------------------------------------
%% Cover and title page
%% ---------------------------------------------------------------------------
% placeholder shown while no logo file is set
\newcommand{\thesis@logoplaceholder}[1]{%
  \begin{tikzpicture}
    \node[draw=#1,dashed,rounded corners=2pt,text=#1,align=center,
      minimum width=6cm,minimum height=\thesis@logoheight,font=\sffamily\footnotesize]
      {\textbf{LOGO}\\\string\thesissetup\{logo=...\}};
  \end{tikzpicture}}
\newcommand{\thesis@putlogo}[2]{% #1 file (may be empty), #2 placeholder colour
  \ifblank{#1}{\thesis@logoplaceholder{#2}}{\includegraphics[height=\thesis@logoheight]{#1}}}

% top band: drawn relative to the page, independent of the margins
\newcommand{\thesis@coverart}[1]{% #1 = band | plain
  \begin{tikzpicture}[remember picture,overlay]
    \coordinate (band-sw) at ([yshift=-\thesis@bandheight]current page.north west);
    \ifstrequal{#1}{band}{%
      \fill[ThesisPrimary] ([shift={(0.3cm,0.3cm)}]band-sw)
        rectangle ([shift={(-0.3cm,-0.28cm)}]current page.north east);
      \node[anchor=south west,inner sep=0] at ([shift={(4.2cm,0.95cm)}]band-sw)
        {\expandafter\thesis@putlogo\expandafter{\thesis@logoband}{white}};
    }{%
      \node[anchor=south west,inner sep=0] at ([shift={(4.2cm,0.95cm)}]band-sw)
        {\expandafter\thesis@putlogo\expandafter{\thesis@logo}{gray}};
    }
  \end{tikzpicture}}

\newcommand{\thesis@person}[2]{{\small\emph{#1}}\\[0.2em]{\normalsize #2}\\[0.6em]}

\newcommand{\thesis@coverpage}[1]{%
  \clearpage
  \expandafter\newgeometry\expandafter{\thesis@covergeometry}%
  \thispagestyle{empty}%
  \begingroup
  \singlespacing\thesis@hf\raggedright
  \thesis@coverart{#1}\par\nointerlineskip
  \vspace*{2.2cm}\vspace*{\stretch{3}}%
  {\Large\bfseries\MakeTextUppercase{\thesis@title}\par}
  \ifdefempty{\thesis@subtitle}{}{{\Large\MakeTextUppercase{\thesis@subtitle}\par}}
  \vspace*{\stretch{2}}%
  {\large\thesis@author}\\[0.6em]
  \thesis@person{\thesis@supervisorlabel}{\thesis@supervisor}%
  \ifdefempty{\thesis@cosupervisor}{}{\thesis@person{\thesis@cosupervisorlabel}{\thesis@cosupervisor}}%
  \vspace*{1.4em}%
  {\small
    \thesis@s{type-\thesis@type}\\
    \thesis@s{submitted-to}\ \thesis@institution\\
    \thesis@s{degree-phrase} \thesis@degree\ \thesis@s{degree-in} \thesis@course\par}
  \vspace*{2em}%
  \ifthesis@jurynote{\small\emph{\thesis@s{jury-note}}\par}\vspace*{3em}\fi
  {\normalsize\thesis@date\par}
  \vspace*{\stretch{1}}%
  \endgroup
  \clearpage\restoregeometry
  \cleardoublepage}

\newcommand{\makecover}{\ifthesis@band\thesis@coverpage{band}\else\thesis@coverpage{plain}\fi}
\newcommand{\maketitlepage}{\thesis@coverpage{plain}}

%% ---------------------------------------------------------------------------
%% Declaration: \makedeclaration[choice]
%% The profile supplies the text with \thesisdeclaration{...}; inside it,
%% \begin{declarationoptions} \declarationoption{key}{text} ... \end{declarationoptions}
%% marks the option whose key equals the choice.
%% ---------------------------------------------------------------------------
\def\thesis@declchoice{}
\newenvironment{declarationoptions}
  {\begin{itemize}[align=left,labelindent=0pt,labelwidth=4mm,labelsep=8mm,leftmargin=12mm]}{\end{itemize}}
\newcommand{\declarationoption}[2]{%
  \item[\ifdefstring{\thesis@declchoice}{#1}{$\boxtimes$}{$\Box$}] #2}
\newcommand{\thesis@field}[2]{\thesis@s{#1}: #2\\}
\newcommand{\makedeclaration}[1][]{%
  \ifdefempty{\thesis@declbody}{%
    \ClassWarningNoLine{thesis-latex}{The profile defines no declaration; \string\makedeclaration\space ignored}}{%
  \def\thesis@declchoice{#1}%
  \chapter*{\thesis@s{decl-title}}\thispagestyle{empty}%
  {\noindent
   \thesis@field{decl-name}{\thesis@author}%
   \thesis@field{decl-title-field}{\thesis@title}%
   \ifdefempty{\thesis@subtitle}{}{\thesis@field{decl-subtitle}{\thesis@subtitle}}%
   \thesis@supervisorlabel: \thesis@supervisor\\
   \ifdefempty{\thesis@cosupervisor}{}{\thesis@cosupervisorlabel: \thesis@cosupervisor\\}%
   \thesis@field{decl-year}{\thesis@date}%
   \thesis@s{decl-course}: \thesis@course\par}
  \vspace{0.3cm}
  \thesis@declbody
  \par\vspace{0.2cm}\noindent
  \thesis@institution, \rule{1.2cm}{0.4pt}/\rule{1.2cm}{0.4pt}/\rule{1.8cm}{0.4pt}\par
  \vspace{0.8cm}\noindent
  \thesis@s{decl-signature}: \underline{\hspace{9cm}}\par
  \cleardoublepage}}

%% ---------------------------------------------------------------------------
%% Abstracts: \begin{abstract}[language] ... \keywords{...} \end{abstract}
%% The work's title is printed above the heading; in the second language the
%% alternative title is used when it is set.
%% ---------------------------------------------------------------------------
\newcommand{\thesis@abshead}[2]{% #1, #2 = macros with the title and subtitle
  \begingroup
  \raggedright\thesis@hf\bfseries\Large
  \MakeTextUppercase{#1}\par
  \ifdefempty{#2}{}{\mdseries\MakeTextUppercase{#2}\par}
  \endgroup}
\renewenvironment{abstract}[1][\thesis@lang]
  {\cleardoublepage\begin{otherlanguage}{#1}%
   \edef\thesis@tmp{#1}%
   \ifdefequal{\thesis@tmp}{\thesis@lang}{\def\thesis@tmp{0}}{%
     \ifdefempty{\thesis@alttitle}{\def\thesis@tmp{0}}{\def\thesis@tmp{1}}}%
   \ifdefstring{\thesis@tmp}{1}%
     {\thesis@abshead\thesis@alttitle\thesis@altsubtitle}%
     {\thesis@abshead\thesis@title\thesis@subtitle}%
   \begingroup\let\clearpage\relax\let\cleardoublepage\relax
   \chapter{\abstractname}\endgroup}
  {\end{otherlanguage}\cleardoublepage}
\newcommand{\keywords}[1]{\par\vspace{0.6cm}\indent\textbf{\thesis@sc{keywords}} #1}

%% ---------------------------------------------------------------------------
%% Other front matter
%% ---------------------------------------------------------------------------
% Dedication: listed in the contents, without a visible heading
\newenvironment{dedication}
  {\cleardoublepage\phantomsection\addcontentsline{toc}{chapter}{\thesis@s{dedication}}%
   \thispagestyle{plain}\vspace*{5cm}\begin{flushright}\itshape}
  {\end{flushright}\cleardoublepage}

% Abbreviations: \begin{abbreviations} \abbrev{API}{Application Programming Interface} ...
\newenvironment{abbreviations}
  {\chapter{\thesis@s{abbreviations}}\vspace{0.5cm}%
   \begin{longtable}{@{}l@{\hspace{6pt}}l@{\hspace{6pt}}p{0.75\textwidth}@{}}}
  {\end{longtable}\cleardoublepage}
\newcommand{\abbrev}[2]{#1 & -- & #2 \\}

%% ---------------------------------------------------------------------------
%% Back matter
%% ---------------------------------------------------------------------------
\defbibheading{thesis}[\thesis@s{bibliography}]{%
  \chapter*{#1}\addcontentsline{toc}{chapter}{#1}\markboth{#1}{#1}}
\newcommand{\thesisbibliography}{\printbibliography[heading=thesis]\cleardoublepage}

% \thesisappendix{I}{Title}{label}  ->  "APPENDIX I   Title", listed in the contents
\newcommand{\thesisappendix}[3]{%
  \cleardoublepage\phantomsection
  \chapter*{\thesis@s{appendix}\ #1\hspace{1cm}{\mdseries #2}}%
  \addcontentsline{toc}{chapter}{\thesis@s{appendix} #1 -- #2}%
  \markboth{\thesis@s{appendix} #1 -- #2}{}%
  \def\@currentlabel{#1}\label{#3}}

%% ---------------------------------------------------------------------------
%% Writing helpers
%% ---------------------------------------------------------------------------
\newcommand{\figref}[1]{\figurename~\ref{#1}}
\newcommand{\tabref}[1]{\tablename~\ref{#1}}
\newcommand{\appref}[1]{\thesis@s{appendix}~\ref{#1}}
\newcommand{\foreign}[2][english]{\textit{\foreignlanguage{#1}{#2}}}
\newcommand{\en}[1]{\foreign[english]{#1}}
\newcommand{\code}[1]{\texttt{#1}}
\newcommand{\pending}[1]{%
  \ifthesis@showpending
    \par\noindent\fcolorbox{ThesisAccent}{ThesisSoft}{%
      \parbox{\dimexpr\linewidth-2\fboxsep-2\fboxrule}{\small\textbf{\thesis@s{pending}} #1}}\par
  \else
    \ClassWarningNoLine{thesis-latex}{Pending content left in the document (page \thepage)}%
  \fi}

%% ---------------------------------------------------------------------------
%% PDF metadata and links (last)
%% ---------------------------------------------------------------------------
\ifdefstring{\thesis@lang}{english}
  {\PassOptionsToPackage{pdflang=en}{hyperref}}{\PassOptionsToPackage{pdflang=pt-PT}{hyperref}}
\RequirePackage[hidelinks,bookmarksnumbered]{hyperref}
\AtBeginDocument{\hypersetup{pdftitle={\thesis@title},pdfauthor={\thesis@author}}}

\endinput
