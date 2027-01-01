% -*- coding: utf-8; mode: latex; -*-
%
% 卒論修論LaTeXクラスファイル
% https://github.com/hosoda-lab/chibatech-am-thesis
%
% Copyright (C) 2026, 2027 Masamichi Hosoda.
% All rights reserved.
%
% Redistribution and use in source and binary forms, with or without
% modification, are permitted provided that the following conditions
% are met:
%
% * Redistributions of source code must retain the above copyright notice,
%   this list of conditions and the following disclaimer.
%
% * Redistributions in binary form must reproduce the above copyright notice,
%   this list of conditions and the following disclaimer in the documentation
%   and/or other materials provided with the distribution.
%
% THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
% AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
% IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
% ARE DISCLAIMED.
% IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
% FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
% DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS
% OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
% HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT
% LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY
% OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF
% SUCH DAMAGE.
%

% FIT向けLaTeXクラスファイル
% https://github.com/trueroad/FITpaper-class
% をベースに設定の追加変更を行った。

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{chibatech-am-thesis}[2027/01/01 ChibaTech AM thesis class]

%%
%% エンジン判定
%%

\RequirePackage{iftex}

\ifLuaTeX\else\ifpTeX\else
  \ClassError{chibatech-am-thesis}{%
    LuaLaTeX or (u)pLaTeX is required.%
  }{%
    This class requires LuaLaTeX, pLaTeX, or upLaTeX.\MessageBreak
    Please compile your document with one of these engines.%
  }
  \expandafter\expandafter\expandafter\endinput
\fi\fi

%%
%% クラスオプション
%%

\newif\if@fitclass@no@ja@font
\newif\if@fitclass@no@lgc@font
\newif\if@fitclass@no@math@font
\newif\if@chibatechamthesis@openright

\@fitclass@no@ja@fontfalse
\@fitclass@no@lgc@fontfalse
\@fitclass@no@math@fontfalse
\@chibatechamthesis@openrightfalse

\DeclareOption{no_jafont_settings}{\@fitclass@no@ja@fonttrue}
\DeclareOption{no_lgcfont_settings}{\@fitclass@no@lgc@fonttrue}
\DeclareOption{no_mathfont_settings}{\@fitclass@no@math@fonttrue}
\DeclareOption{openright}{\@chibatechamthesis@openrighttrue
  \PassOptionsToClass{\CurrentOption}{jlreq}}

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{jlreq}}

\ProcessOptions

%%
%% 前提条件
%%

%
% 用紙サイズ
%   A4 (210 mm x 297 mm)
% 本文フォントサイズ
%   12ポイント = 12bp
% 本文行長
%   全角38文字 = 38zw
% 本文行数
%   29行
%
% 厳密なフォーマット規定はないが、
% 概ね今野研LaTeX版テンプレートに準じる
% （フォントサイズがptかbpかなどは異なる）
% その他はデフォルト
%

%%
%% 版面設定してjlreq.clsをロード
%%

% 和欧文フォントサイズ比
% LuaLaTeXでは1:和文を基準として欧文をフォント設定で拡大する
\def\fitclass@jafontscale{1}
%\def\fitclass@jafontscale{0.962216}
\ifptex
  % (u)pLaTeXでは0.952381 = 1/1.05:欧文を5 %拡大相当にする
  \def\fitclass@jafontscale{0.952381}
\fi

\LoadClass[%
  report,%             reportスタイル
  paper=a4,%           用紙サイズA4
  jafontsize=12bp,%    本文フォントサイズ12ポイント
  jafontscale=\fitclass@jafontscale,% 和欧文フォントサイズ比
  line_length=38zw,%   カラム幅は和文文字幅38文字分
  number_of_lines=29,% 行数29行
  jlreq_notes%         JLReqコメントを表示
]{jlreq}

% 和欧文スケール比を設定
\ifx\Cjascale\@undefined
  \edef\Cjascale{\fitclass@jafontscale}
\fi

%%
%% 柱の設定
%%

% 通常ページ(headings)設定（両面印刷twosideの場合は偶数ページは左右逆）
\ModifyPageStyle{headings}{
  running_head_position = top-left,%  柱を左上に配置
  nombre_position       = top-right,% ノンブルを右上に配置
}
% 章開始ページ(plain)設定
\ModifyPageStyle{plain}{
  nombre_position = top-right% ノンブルを右上に配置、柱は無し
}
% \chapterの最初のページにplainスタイルを適用
\ModifyHeading{chapter}{
  pagestyle = plain
}
% 通常ページとしてheadingsスタイルを適用
\pagestyle{headings}

%%
%% フォント設定
%%

%
% LuaLaTeXでいずれかのフォント設定する場合はfontspecを読み込む
%
\ifLuaTeX
  \if@fitclass@no@ja@font
    \if@fitclass@no@lgc@font
      \if@fitclass@no@math@font
        % いずれのフォントも設定しないので読み込まない
      \else
        \RequirePackage[no-math]{fontspec}
      \fi
    \else
      \RequirePackage[no-math]{fontspec}
    \fi
  \else
    \RequirePackage[no-math]{fontspec}
  \fi
\fi

%
% 和文フォント設定
%
\if@fitclass@no@ja@font
\else

\ifLuaTeX
%
% LuaLaTeX 用和文フォント設定
%

% LuaTeX-ja を使う
% （LuaLaTeX を使っていれば jlreq.cls が自動的にロードする）
% haranoaji: 和文フォントは原ノ味フォントを使う
% deluxe:    複数のウェイトを使う
% match:     欧文フォントのファミリ指定と連動させる
% nfss-only: luatexja-fontspec を使わない（メモリ・時間節約）
% jfm_...:   JFM は jlreq のものを使う
%
\RequirePackage[haranoaji,deluxe,match,nfssonly,%
  jfm_yoko=jlreq,jfm_tate=jlreqv]{luatexja-preset}

\fi

\fi

%
% 欧文 (LGC) フォント設定
%
\if@fitclass@no@lgc@font
\else

\ifLuaTeX

%
% LuaLaTeX 用欧文フォント設定
%
% ここでは和欧文ファミリ連動の考慮はしない。
% 和文フォント設定時に luatexja-preset または luatexja-fontspec に対して
% match オプションを使うなどの必要がある。
%
% セリフフォントは STIX 2 を使用
% サンセリフフォント、等幅フォントは TeX Gyre を使用
% 和文と同サイズだと小さく見えるため 5% 拡大
%
\setmainfont[Scale=1.05]{STIX Two Text}
\setsansfont[Scale=1.05]{TeX Gyre Heros}
\setmonofont[Scale=1.05]{TeX Gyre Cursor}

\else\ifptex

%
% (u)pLaTeX 用欧文フォント設定
%
% TeX Gyre を使用
%
\RequirePackage[T1]{fontenc}
\RequirePackage{tgtermes}% TeX Gyre Termes
\RequirePackage{tgheros}%  TeX Gyre Hereos
\RequirePackage{tgcursor}% TeX Gyre Cursor

\fi\fi

\fi

%
% 数式フォント設定
%
\if@fitclass@no@math@font
\else

\ifLuaTeX

%
% LuaLaTeX 用数式フォント設定
%
% 数式フォントは STIX 2 を使用
% 和文と同サイズだと小さく見えるため 5% 拡大
%
\RequirePackage{amsmath}
\RequirePackage{unicode-math}
\unimathsetup{math-style=ISO,bold-style=ISO}
\setmathfont[Scale=1.05]{STIX Two Math}

\else\ifptex

%
% (u)pLaTeX 用数式フォント設定
%
% newtx を使用
%
\RequirePackage{amsmath}
\RequirePackage{newtxmath}

\fi\fi

\fi

%%
%% 概要設定
%%

\RenewDocumentEnvironment{abstract}{ +b }{%
  \gdef\chibatechamthesis@storedabstract{#1}% 中身をグローバルに保存
}{}

%%
%% タイトル設定
%%

\RequirePackage{tikz}
\RequirePackage{tcolorbox}

\renewcommand\maketitle{%
  \@maketitle%
}

% #1: アンカー, #2: フォント指定, #3/#4: x/y座標, #5: 文字列
\newcommand{\chibatechamthesis@CoverText}[5]{%
  \node[anchor=#1,align=center,inner sep=0pt,font=#2] at
    ([xshift=#3mm,yshift=-#4mm]current page.north west) {#5};%
}
\newcommand{\chibatechamthesis@CoverRule}[4]{%
  \draw[line width=#4]
    ([xshift=#2mm,yshift=-#1mm]current page.north west) --
    ([xshift=#3mm,yshift=-#1mm]current page.north west);%
}

\newcommand{\chibatechamthesis@MakeCover}{%
  \thispagestyle{empty}%
  \null% overlayだけでページが空と判定されないようにする
  \begin{tikzpicture}[remember picture,overlay]
    % 見出し
    \chibatechamthesis@CoverText{center}{%
      \sffamily\gtfamily\mdseries%
      \fontsize{13bp}{17bp}\selectfont}{105}{41}{%
      \chibatechamthesis@fiscalyear}
    \chibatechamthesis@CoverText{center}{%
      \sffamily\gtfamily\mdseries%
      \fontsize{22bp}{29bp}\selectfont}{105}{54}{%
      \chibatechamthesis@thesistype}

    % 研究題目・副題
    \chibatechamthesis@CoverText{west}{%
      \sffamily\gtfamily\mdseries%
      \fontsize{12bp}{16bp}\selectfont}{30}{89}{%
      研究題目}
    \chibatechamthesis@CoverRule{94.5}{51}{180}{1pt}
    \chibatechamthesis@CoverText{west}{%
      \sffamily\gtfamily\mdseries%
      \fontsize{12bp}{16bp}\selectfont}{34}{104.5}{（副題）}
    \chibatechamthesis@CoverRule{107.3}{50}{180}{1pt}
    \chibatechamthesis@CoverText{center}{%
      \sffamily\gtfamily\mdseries%
      \fontsize{12bp}{16bp}\selectfont}{115}{104.5}{%
      \chibatechamthesis@subtitle}
    \chibatechamthesis@CoverText{center}{%
      \sffamily\gtfamily\mdseries%
      \fontsize{12bp}{16bp}\selectfont}{115.5}{89}{%
      \chibatechamthesis@title}

    % 学生・教員情報
    \chibatechamthesis@CoverText{west}{%
      \sffamily\fontsize{12bp}{16bp}\selectfont}{56}{181}{学生番号}
    \chibatechamthesis@CoverRule{183.5}{77}{173}{1pt}
    \chibatechamthesis@CoverText{center}{%
      \sffamily\gtfamily\mdseries%
      \fontsize{12bp}{16bp}\selectfont}{125}{181}{%
      \chibatechamthesis@numid%
      \ifx\chibatechamthesis@numidtwo\@undefined\else%
      , \chibatechamthesis@numidtwo%
      \fi}

    \chibatechamthesis@CoverText{west}{%
      \sffamily\gtfamily\mdseries%
      \fontsize{12bp}{16bp}\selectfont}{56}{194}{氏　名}
    \chibatechamthesis@CoverRule{196.2}{77}{173}{1pt}
    \chibatechamthesis@CoverText{center}{%
      \sffamily\gtfamily\mdseries%
      \fontsize{12bp}{16bp}\selectfont}{125}{194}{%
      \chibatechamthesis@author%
      \ifx\chibatechamthesis@authortwo\@undefined\else%
      ，\chibatechamthesis@authortwo%
      \fi}

    \chibatechamthesis@CoverText{west}{%
      \sffamily\gtfamily\mdseries%
      \fontsize{12bp}{16bp}\selectfont}{56}{207}{指導教員}
    \chibatechamthesis@CoverRule{209.2}{77}{173}{1pt}
    \chibatechamthesis@CoverText{center}{%
      \sffamily\gtfamily\mdseries%
      \fontsize{12bp}{16bp}\selectfont}{125}{207}{%
      \chibatechamthesis@advisor}

    \chibatechamthesis@CoverText{west}{%
      \sffamily\gtfamily\mdseries%
      \fontsize{12bp}{16bp}\selectfont}{56}{222}{担任教員}
    \chibatechamthesis@CoverRule{222.5}{77}{173}{1pt}
    \chibatechamthesis@CoverText{center}{%
      \sffamily\gtfamily\mdseries%
      \fontsize{12bp}{16bp}\selectfont}{125}{220.3}{%
      \chibatechamthesis@classadvisor}
    \chibatechamthesis@CoverRule{235.2}{77}{173}{1pt}
    \chibatechamthesis@CoverText{center}{%
      \sffamily\gtfamily\mdseries%
      \fontsize{12bp}{16bp}\selectfont}{125}{233}{%
      \chibatechamthesis@subclassadvisor}

    \chibatechamthesis@CoverText{west}{%
      \sffamily\fontsize{12bp}{16bp}\selectfont}{56}{248.5}{%
      提出年月日}
    \chibatechamthesis@CoverRule{249.2}{81}{172}{1pt}
    \chibatechamthesis@CoverText{center}{%
      \sffamily\gtfamily\mdseries%
      \fontsize{12bp}{16bp}\selectfont}{126.5}{247}{%
      \chibatechamthesis@date}
  \end{tikzpicture}%
}

\def\@maketitle{%
  \begin{titlepage}
    \chibatechamthesis@MakeCover
  \end{titlepage}

  \if@chibatechamthesis@openright \cleardoublepage \else \clearpage \fi
  \thispagestyle{empty}
  \begin{tcolorbox}[
      colback=white,%  背景色
      colframe=black,% 枠線の色
      arc=0mm,%        角の丸み（0mmで直角）
      top=2\zh,%       本文と上枠間の余白
      bottom=4\zh%     本文と下枠間の余白
    ]
    {\centering
      {\Huge \chibatechamthesis@abstracttitle}\\  % 概要用タイトル
      {\large%
        \vspace{.75\zh}
        \chibatechamthesis@numid
        \hspace{1\zw}\chibatechamthesis@author%
        \ifx\chibatechamthesis@numidtwo\@undefined\else%
        ，\chibatechamthesis@numidtwo
        \hspace{1\zw}\chibatechamthesis@authortwo%
        \fi \\  % 著者
        \vspace{.75\zh}
      }
    }
    {\sffamily\gtfamily 概要：}%
    \noindent\chibatechamthesis@storedabstract
  \end{tcolorbox}

  \cleardoublepage
  \pagenumbering{roman}
  \setcounter{page}{1}
  \tableofcontents

  \cleardoublepage
  \pagenumbering{arabic}
  \setcounter{page}{1}
}

% 年度設定
\newcommand{\fiscalyear}[1]{\def\chibatechamthesis@fiscalyear{#1}}
% 論文種別設定
\newcommand{\thesistype}[1]{\def\chibatechamthesis@thesistype{#1}}
% 研究題目（表紙用）設定
\renewcommand{\title}[1]{\def\chibatechamthesis@title{#1}}
% 副題（表紙用）設定
\newcommand{\subtitle}[1]{\def\chibatechamthesis@subtitle{#1}}
% 学生番号設定
\newcommand{\numid}[1]{\def\chibatechamthesis@numid{#1}}
\newcommand{\numidtwo}[1]{\def\chibatechamthesis@numidtwo{#1}}
% 氏名設定
\renewcommand{\author}[1]{\def\chibatechamthesis@author{#1}}
\newcommand{\authortwo}[1]{\def\chibatechamthesis@authortwo{#1}}
% 指導教員設定
\newcommand{\advisor}[1]{\def\chibatechamthesis@advisor{#1}}
% 担任教員（正）設定
\newcommand{\classadvisor}[1]{\def\chibatechamthesis@classadvisor{#1}}
% 担任教員（副）設定
\newcommand{\subclassadvisor}[1]{\def\chibatechamthesis@subclassadvisor{#1}}
% 提出日設定
\renewcommand{\date}[1]{\def\chibatechamthesis@date{#1}}
% タイトル（概要用）設定
\newcommand{\abstracttitle}[1]{\def\chibatechamthesis@abstracttitle{#1}}

%%
%% 見出し
%%

%
% \chapter, \section, \subsection, \subsubsection,
% \paragraph, \subparagraph
%
% ゴシック太字からゴシックへ変更、サイズは維持
%
\ModifyHeading{chapter}{
  font={\huge\sffamily\gtfamily\mdseries}
}
\ModifyHeading{section}{
  font={\Large\sffamily\gtfamily\mdseries}
}
\ModifyHeading{subsection}{
  font={\large\sffamily\gtfamily\mdseries}
}
\ModifyHeading{subsubsection}{
  font={\normalsize\sffamily\gtfamily\mdseries}
}
\ModifyHeading{paragraph}{
  font={\normalsize\sffamily\gtfamily\mdseries}
}
\ModifyHeading{subparagraph}{
  font={\normalsize\sffamily\gtfamily\mdseries}
}

%
% caption
%
% cationラベル（「図1：」の部分）をゴシック太字からゴシックへ変更
% caption本文（「図1：」の後の部分）も同様
%
\jlreqsetup{
  caption_font={\sffamily\gtfamily\mdseries},
  caption_label_font={\sffamily\gtfamily\mdseries}
}

%
% description
%
% ゴシック太字からゴシックへ変更
%

\renewcommand{\descriptionlabel}[1]{\normalfont\sffamily\gtfamily\mdseries #1}

%%
%% 謝辞
%%

\newcommand{\acknowledgment}[1]{%
  \chapter*{謝辞}
  \addcontentsline{toc}{chapter}{謝辞}
  #1}

%%
%% 参考文献
%%

%
% 本文フォント設定のまま変更しないが、本文がデフォルトとは違うサイズなので、
% そのままだと行長が字幅の整数倍になっておらず最終行の和文がズレる。
% ズレを防止するため行長を字幅の整数倍にする。
%

%
% FIT向けLaTeXクラスファイル
% https://github.com/trueroad/FITpaper-class
% を改変
%
% 参考文献の行長を字幅の整数倍にする
% https://gist.github.com/trueroad/80630e95df5af0234e36270b019e6458
% を改変
%
\renewenvironment{thebibliography}[1]{%
  \jlreq@oldfontcommand@enable
  \chapter*{\refname}% 変更
  \addcontentsline{toc}{chapter}{\refname}% 追加：目次に出す
  \@mkboth{\refname}{\refname}%
  \list{\@biblabel{\@arabic\c@enumiv}}%
      {\settowidth\labelwidth{\@biblabel{#1}}%
      \@tempdima\linewidth
      \advance\@tempdima-\labelwidth
      \advance\@tempdima-\labelsep
      \@tempdimb\@tempdima
      \@tempdimc 1\zw
      \divide\@tempdima\@tempdimc
      \multiply\@tempdima\@tempdimc
      \advance\@tempdimb-\@tempdima
      \advance\labelsep\@tempdimb
      \leftmargin\labelwidth
      \advance\leftmargin\labelsep
      \itemindent=0pt
      \@openbib@code
      \usecounter{enumiv}%
      \let\p@enumiv\@empty
      \renewcommand\theenumiv{\@arabic\c@enumiv}}%
  \sloppy
  \clubpenalty4000
  \@clubpenalty\clubpenalty
  \widowpenalty4000%
  \sfcode`\.\@m
}{%
  \def\@noitemerr
    {\@latex@warning{Empty `thebibliography' environment}}%
  \endlist
  \jlreq@oldfontcommand@disable
}

%%
%% ipsjunsrt.bst対策
%%

%
% .bibのurlが\urlで囲われている場合といない場合の
% 両方に対応する対策として内部マクロ\fitclass@autourlを用意する。
% \urlがあり、かつ、引数が\urlで囲われていない場合は\urlで囲う、
% そうでない場合は引数をそのままとする。
%

\ExplSyntaxOn

% \fitclass@autourl の本定義をする内部関数 \fitclass@setup@autourl を用意
\cs_new_protected:Npn \fitclass@setup@autourl {
  \cs_if_exist:NTF \url {
    % \url がある
    \cs_set:Npn \fitclass@autourl ##1 {
      \tl_if_blank:nF { ##1 }{
        % 引数から前後の空白を除いた状態で先頭トークンが \url か判定
        \tl_if_head_eq_meaning:nNTF { ##1 } \url
          { ##1 }%       すでに \url があるので引数そのまま
          { \url{##1} }% \url が無いので引数を \url で囲む
      }
    }
  }{
    % \url が無い：引数そのまま
    \cs_set:Npn \fitclass@autourl ##1 { ##1 }
  }
}

% \fitclass@autourl の仮定義（引数そのまま、本定義前でもエラーにしない）
\cs_new:Npn \fitclass@autourl #1 { #1 }

\ExplSyntaxOff

% 本文開始時に本定義を実施
% （プリアンブルでurlパッケージをロードするか否かで動作が変わる）
\AtBeginDocument{\fitclass@setup@autourl}

%
% ipsjunsrt.bstで使用されている各種マクロを定義
%

% From ipsj.cls for ipsjunsrt.bst
\def\：{\nobreak\protect\makebox[1\zw][l]{：}\ignorespaces}
\def\refdatej#1{\normalfont （参照{#1}）\<}
\def\refdatee#1{\normalfont (accessed {#1})}
\def\doi#1{\normalfont DOI: #1}
% 内部マクロを使用する定義
\def\urlj#1{%
  \normalfont 入手先$\langle$\nobreak{%
    \fitclass@autourl{#1}}\nobreak$\rangle$}
\def\urle#1{%
  \normalfont available from $\langle$\nobreak{%
    \fitclass@autourl{#1}}\nobreak$\rangle$}
