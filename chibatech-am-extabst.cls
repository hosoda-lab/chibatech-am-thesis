% -*- coding: utf-8; mode: latex; -*-
%
% 卒論概要LaTeXクラスファイル
% https://github.com/hosoda-lab/chibatech-am-thesis
%
% Copyright (C) 2026 Masamichi Hosoda.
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
\ProvidesClass{chibatech-am-extabst}
              [2026/12/13 ChibaTech AM extended abstract class]

%%
%% エンジン判定
%%

\RequirePackage{iftex}

\ifLuaTeX\else\ifpTeX\else
  \ClassError{chibatech-am-extabst}{%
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

\@fitclass@no@ja@fontfalse
\@fitclass@no@lgc@fontfalse
\@fitclass@no@math@fontfalse

\DeclareOption{no_jafont_settings}{\@fitclass@no@ja@fonttrue}
\DeclareOption{no_lgcfont_settings}{\@fitclass@no@lgc@fonttrue}
\DeclareOption{no_mathfont_settings}{\@fitclass@no@math@fonttrue}

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{jlreq}}

\ProcessOptions

%%
%% 前提条件
%%

%
% 卒業論文概要Word2026.docx
% に明記されているフォーマット
%
% 頁数：1件2頁（A4サイズ）
% 余白：上下20mm，左右18mm
% 段組：タイトルは一段組み，本文は二段組み
% 色：カラー可（ただしモノクロ印刷も考慮するとよい）
% 推奨フォントサイズ：タイトル18pt，名前・指導教員11pt
%     本文10pt，図表キャプション9pt
%

%
% 本文フォントサイズ
%   10ポイント = 10 bp
% ※：TeX以外のptは、TeXではbpに相当するサイズ
%
% 今野研LaTeX版テンプレートは10ptのujarticleで\normalsizeなので
% 本文フォントサイズ10 pt、行送り15 ptだが、
% 10 pt = 9.996264 bpなので少し小さい上、
% 和文のみさらに0.962216倍になるのでさらに小さい。
%

%%
%% 横方向の計算
%%

% カラム一行当たりの和文文字数：23文字
% （卒業論文概要Word2026.docxでの実測値）
% 今野研LaTeX版テンプレートの実測値は25文字だが、
% フォントサイズが違うので23文字の方を採用する

% カラム幅（和文文字幅の整数倍）
% 10 bp × 23 文字 = 230 bp

% 左カラム＋カラム間＋右カラム
% （横210 mm - 左マージン18 mm - 右マージン18 mm） = 174 mm
% = 493.22834646 bp

% カラム間
% 493.22834646 bp - 左カラム幅230 bp - 右カラム幅230 bp = 33.22834646 bp

% 左右マージンは左右対称になればよいのでjlreq.clsに計算してもらう
% （二段組としてカラム幅とカラム間のみ指定、端数が左右マージンに出る）

%%
%% 縦方向の計算
%%

% 本文行数：48行
% 卒業論文概要Word2026.docxでの実測値は50行
% 今野研LaTeX版テンプレートの実測値は48行＋α（端数がある）
%
% 50行で行送りを計算すると行間が詰まりすぎてJLReqコメント
% 「JLReqnote:行間は二分以上全角以下が望ましい(2.4.2.d 注3)．」
% が出る。15 bp以上20 bp以下なら出ない。48行ならこれを満たす。

% カラム高さ
% （縦297 mm - 上20 mm - 下20 mm） = 257 mm

% 行送り（50行の場合）
% 257 mm ÷ 50行 = 5.14 mm
% = 14.57007874 bp
% 行送り（48行の場合）
% 257 mm ÷ 48行 = 5.35416667 mm
% = 15.17716535 bp
%
% 今野研LaTeX版テンプレートの本文のサイズ／行送り比と同じになるよう
% 行送りを15 bpに設定する。切った端数の分、上下マージンが少し増える。

% 上下マージンは上下対称になればよいのでjlreq.clsに計算してもらう
% （行数と行送りのみ指定、端数が上下マージンに出る）

%%
%% 版面設定して jlreq.cls をロード
%%

% 和欧文フォントサイズ比
% LuaLaTeXでは1: 和文を基準として欧文をフォント設定で拡大する
\def\fitclass@jafontscale{1}
\ifx p\fitclass@engine
  % (u)pLaTeXでは0.952381 = 1/1.05: 欧文を5 %拡大相当にする
  \def\fitclass@jafontscale{0.952381}
\fi

\LoadClass[%
  twocolumn,%                二段組
  paper=a4,%                 用紙サイズ A4
  jafontsize=10bp,%          本文フォントサイズ10ポイント
  jafontscale=\fitclass@jafontscale,% 和欧文フォントサイズ比
  line_length=23zw,%         カラム幅は和文文字幅23文字分
  number_of_lines=48,%       行数
  baselineskip=15bp,%        行送り
  column_gap=33.22834646bp,% カラム間
  jlreq_notes%               JLReqコメントを表示
]{jlreq}

% ノンブル無し
\pagestyle{empty}

% 和欧文スケール比を設定
\ifx\Cjascale\@undefined
  \edef\Cjascale{\fitclass@jafontscale}
\fi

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
%% タイトル設定
%%

% 段抜きでタイトル、著者、指導教員を出力
\renewcommand\maketitle{%
  \twocolumn[\@maketitle]%
}

%
% タイトル：
%   ゴシック・サンセリフ系フォント（卒業論文概要Word2026.docx設定値）
%   サイズ18 bp（卒業論文概要Word2026.docx規定値）
%   行送りは「行グリッド線に合わせる」に従って本文行送りの整数倍となる
%   15 bp x 2 = 30 bp
% 著者・指導教員：明朝・セリフ系フォント（卒業論文概要Word2026.docx設定値）
%   サイズ11 bp（卒業論文概要Word2026.docx規定値）
%   行送りは本文行送りの1.5倍（合計2行で本文行送りと合う）となる
%   15 bp x 1.5 = 22.5 bp
% 指導教員の次に11ポイント1行の空行がある（卒業論文概要Word2026.docx）
% ので相当するアキとして本文行送り分1行分を設定
%
\def\@maketitle{%
  \centering

  {\jafontsize{18bp}{30bp}\selectfont \sffamily \gtfamily
    {\chibatechamthesis@title}} \par
  \begin{flushright}
    \jafontsize{11bp}{22.5bp}\selectfont
    {\chibatechamthesis@author} \\
    {指導教員\quad\chibatechamthesis@advisor}
  \end{flushright}
  \vspace{15bp}
}

% 表紙用タイトル設定
\renewcommand{\title}[1]{\def\chibatechamthesis@title{#1}}
% 著者設定
\renewcommand{\author}[1]{\def\chibatechamthesis@author{#1}}
% 指導教員設定
\newcommand{\advisor}[1]{\def\chibatechamthesis@advisor{#1}}

%%
%% 見出し
%%

%
% \section, \subsection, \subsubsection
%
% フォントサイズ、行送りは
% 本文と同じ（卒業論文概要Word2026.docxのsection相当行の設定値）
% ゴシック太字からゴシックへ変更
%
% 前後のアキは特に規定はないが
% 卒業論文概要Word2026.docxでは前に空行1行入っているので
% 前1行、後0行とする
%
\ModifyHeading{section}{%
  font={\normalsize\sffamily\gtfamily},%
  lines=1, before_lines=1, after_lines=0,%
  before_space=0pt, after_space=0pt}
\ModifyHeading{subsection}{%
  font={\normalsize\sffamily\gtfamily},%
  lines=1, before_lines=1, after_lines=0,%
  before_space=0pt, after_space=0pt}
\ModifyHeading{subsubsection}{%
  font={\normalsize\sffamily\gtfamily},%
  lines=1, before_lines=1, after_lines=0,%
  before_space=0pt, after_space=0pt}

%
% 見出しが連続した場合は特に規定は無いが
% 先頭の見出しのみ前1行開ける
%
\SetBlockHeadingSpaces{
  {_section{lines=1, before_lines=1, after_lines=0,
      before_space=0pt, after_space=0pt},
   _subsection{lines=1, before_lines=0, after_lines=0,
      before_space=0pt, after_space=0pt},
   _subsubsection{lines=1, before_lines=0, after_lines=0,
      before_space=0pt, after_space=0pt}},
  {_section{lines=1, before_lines=1, after_lines=0,
      before_space=0pt, after_space=0pt},
   _subsection{lines=1, before_lines=0, after_lines=0,
      before_space=0pt, after_space=0pt}},
  {_subsection{lines=1, before_lines=1, after_lines=0,
      before_space=0pt, after_space=0pt},
   _subsubsection{lines=1, before_lines=0, after_lines=0,
      before_space=0pt, after_space=0pt}}}

%
% \paragraph, \subparagprah
%
% 特には設定されていないが使えるようにしておく
% ゴシック太字からゴシックへ変更
%
\ModifyHeading{paragraph}{font={\normalsize\sffamily\gtfamily}}
\ModifyHeading{subparagraph}{font={\normalsize\sffamily\gtfamily}}

%
% caption
%
% cationラベル（「図1：」の部分）をゴシック太字からゴシックへ変更
% caption本文（「図1：」の後の部分）も同様
% サイズ9 bp（卒業論文概要Word2026.docx規定値）
% 行送りは本文のサイズ／行送り比と同等に設定
%
\jlreqsetup{
  caption_font={%
    \jafontsize{9bp}{13.5bp}\selectfont\sffamily\gtfamily\mdseries},
  caption_label_font={%
    \jafontsize{9bp}{13.5bp}\selectfont\sffamily\gtfamily\mdseries}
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
  \section*{謝辞}
  #1}

%%
%% 参考文献
%%

%
% 卒業論文概要Word2026.docxでは本文と同じだが、
% 今野研LaTeX版テンプレートでは\smallになっていた（見出しも）ので
% これと同様に小さくする。
% サイズと行送りはキャプションと同じにする。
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
  \jafontsize{9bp}{13.5bp}\selectfont% 追加：フォントサイズ・行送り変更
  \section*{\refname}% 変更を元に戻す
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

%%
%% TODO
%%

%
% 図表の行取り
%
% 図表以外はすべて本文フォント行送りの整数倍になるよう
% 行取りしているので基本的には2段組の左右の行位置が一致する。
% しかし、図表については行取りできないのでその下はズレてしまう。
%
% なお、FIT向けLaTeXクラスファイル
% https://github.com/trueroad/FITpaper-class
% はそもそも見出しの行取りができないので
% 図表がなくても左右の行位置がズレる。
% そのため気にしないのも一つの方法である。
%
