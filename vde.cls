% 2025 Prof. Dr. Matthias Jung, VDE Bayern
\ProvidesClass{vde}[2025/09/24 VDE Klasse basierend auf scrartcl]

% Pass Options to scrartcl and process them
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{scrartcl}}
\ProcessOptions\relax

% Load base class:
\LoadClass[
    fontsize=10pt,
    titlepage=false,
    twocolumn,
    parskip=false,
    captions=tableabove
]{scrartcl}
\KOMAoptions{paper=a4} % Set KOMA key-value options separately for wrapper classes

% Packages:
\RequirePackage{geometry}
\RequirePackage{fontspec}
\RequirePackage{scrletter}
\RequirePackage{etoolbox}
\RequirePackage{graphicx}
\RequirePackage{url}

% Settings:
\geometry{
    left=2cm,
    right=2cm,
    top=2cm,
    bottom=2.5cm
}

% Fonts:
\setmainfont{Times New Roman}
\setkomafont{section}{\normalfont\bfseries\fontsize{14pt}{14pt}\selectfont}
\setkomafont{subsection}{\normalfont\bfseries\fontsize{12pt}{12pt}\selectfont}
\setkomafont{subsubsection}{\normalfont\bfseries\fontsize{10pt}{10pt}\selectfont}
\setkomafont{paragraph}{\normalfont\bfseries\fontsize{10pt}{10pt}\selectfont}

% Variables:
\newcommand{\@authorblock}{}%
\renewcommand{\author}[1]{%
    \ifx\@authorblock\@empty
        \gdef\@authorblock{{\normalsize #1}}%
    \else
        \gappto\@authorblock{\par{\normalsize #1}}%
    \fi
}
\newcommand{\affiliation}[1]{%
    \gappto\@authorblock{{, \normalsize #1}}%
}
\newcommand{\email}[1]{%
    \gappto\@authorblock{{, \normalsize #1\par\vskip 0.25\baselineskip}}%
}

% Title:
\makeatletter
\newcommand{\@abstract}{}
\RenewDocumentEnvironment{abstract}{+b}{%
    \gdef\@abstract{#1}%
}{}
\renewcommand*{\@maketitle}{%
    \begin{flushleft}%
        {\fontsize{16pt}{16pt}\selectfont\bfseries \@title \par}%
        \vskip 1\baselineskip%
        \@authorblock\par%
    \end{flushleft}
    \ifdefempty{\@abstract}{}{%
        \addsec*{\abstractname}%
        {\normalsize \@abstract\par}%
    }
    \par
    \vskip 2\baselineskip
}%
\def\ps@plain{\ps@empty}
\makeatother

% Spacing:
\frenchspacing
\setlength{\parskip}{0em}
\setlength{\parindent}{0em}
\setlength{\intextsep}{1em}
\setlength{\textfloatsep}{1em}
\setlength{\floatsep}{1em}
\setlength{\abovedisplayskip}{1em}
\setlength{\belowdisplayskip}{1em}
\setlength{\abovedisplayshortskip}{0em}
\setlength{\belowdisplayshortskip}{1em}
\RedeclareSectionCommand[
    beforeskip=2em,
    afterskip=0.75em
]{section}
\RedeclareSectionCommand[
    beforeskip=1.5em,
    afterskip=0.5em
]{subsection}
\RedeclareSectionCommand[
    beforeskip=1.5em,
    afterskip=0.5em
]{subsubsection}
\RedeclareSectionCommand[
    beforeskip=1em,
    afterskip=-0.5em
]{paragraph}

% Captions:
\setkomafont{captionlabel}{\bfseries}
\setcapindent{0em}

% Pagestyle:
\KOMAoptions{plainfootsepline=false,plainheadsepline=false}
\AtBeginDocument{\thispagestyle{empty}\pagestyle{empty}}