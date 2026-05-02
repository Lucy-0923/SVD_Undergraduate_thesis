% vim:filetype=tex:tabstop=2
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{CUMTBTemplate}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexart}}
\ProcessOptions\relax
\LoadClass{ctexart}
\usepackage{geometry}
\newgeometry{left=2.5cm, right=2.0cm, top=2.88cm, bottom=3.25cm}
%\textwidth=165mm
%\textheight 236mm
%\hoffset=-12mm
%\voffset -17mm
\usepackage[thmmarks]{ntheorem}
\usepackage{fancyhdr}%设置页眉、页脚。
\pagestyle{plain}
\pagestyle{fancy}
% \footskip=25mm %设置页脚距离
\cfoot{\fontsize{10.5pt}{25pt}\mdseries\thepage}%设置页脚为页码
\rhead{}
\lhead{}
\usepackage{amsfonts}
\usepackage{amssymb}
\usepackage{longtable}
\usepackage{mathrsfs}
\usepackage{array}
\usepackage{multirow}
\usepackage[all,pdf]{xy}
\usepackage{setspace}
\usepackage{graphicx}
\usepackage{framed}
\usepackage{cprotect}
\usepackage{tabularx}
\usepackage{float}
\usepackage{listings}
\usepackage{pdfpages}
\usepackage{amsmath}
\usepackage{mathtools}
\usepackage{multirow,makecell}
\usepackage{longtable}
%\usepackage{tocloft}
\usepackage{cases}
\usepackage{makeidx}
\usepackage[numbers,super,sort&compress,square]{natbib}
\usepackage{natbibspacing}
\usepackage{bibspacing}
\usepackage{pifont}
\usepackage{booktabs}
\usepackage{cmap}
\usepackage{times}
\usepackage[titletoc]{appendix}
\usepackage{titlesec}%调整标题段落
\usepackage{indentfirst}%首段缩进
\usepackage{titletoc}%调整目录
%\usepackage[toc]{multitoc}%调整目录为双页排版，本论文模板不需要
\usepackage[T1]{fontenc}
\usepackage{xpatch}
\usepackage{caption,subcaption}
\usepackage{ragged2e}%对齐
\usepackage[pdfstartview=FitH,
CJKbookmarks=true,
bookmarksnumbered=true,
bookmarksopen=true,
colorlinks,
pdfborder=001,
linkcolor=blue,
anchorcolor=blue,
citecolor=blue,
]{hyperref}%去掉参考文献上的链接
\hypersetup{hidelinks}

%开始设置字体
%这部分是本.cls文件中唯一有可能可以修改的地方
\setCJKfamilyfont{zhHeiti}{simhei.ttf}        %设置CJK字体黑体（如果显示错误，需要在自己的电脑中找到黑体字体名来替换“simhei.ttf”）
\setCJKfamilyfont{zhSongti}{simsun.ttc}       %设置CJK字体宋体（如果显示错误，需要在自己的电脑中找到宋体字体名来替换“simsun.ttc”）
\setCJKfamilyfont{zhKaiti}{simkai.ttf}       %设置CJK字体楷体（如果显示错误，需要在自己的电脑中找到楷体字体名来替换“simkai.ttfn”）
\newCJKfontfamily\BSongti{simsun.ttc}[AutoFakeBold=2.5]%设置加粗的宋体（如果显示错误，需要在自己的电脑中找到宋体字体名来替换“simsun.ttc”）
\newCJKfontfamily\BHeiti{simhei.ttf}[AutoFakeBold=2.5]%设置加粗的黑体（如果显示错误，需要在自己的电脑中找到黑体字体名来替换“SimHei”）
\newfontfamily{\eSong}{simsun.ttc}[AutoFakeBold=2.5]%设置加粗英文宋体（如果显示错误，需要在自己的电脑中找到宋体字体名来替换“simsun.ttc”）
\newfontfamily{\eHei}{simhei.ttf}[AutoFakeBold=2.5]%设置加粗英文黑体（如果显示错误，需要在自己的电脑中找到黑体字体名来替换“SimHei”）
%结束唯一有可能可以修改的地方
\newcommand*{\Heiti}{\CJKfamily{zhHeiti}} %使用黑体
\newcommand*{\Songti}{\CJKfamily{zhSongti}} %使用宋体
\newcommand*{\Kaiti}{\CJKfamily{zhKaiti}} %使用楷体
%结束设置字体




%取消断词
\tolerance=1
\emergencystretch=\maxdimen
\hyphenpenalty=10000
\hbadness=10000
%取消断词结束

%开始设置一些公式行距等格式
\newcommand{\formatSpacing}
{
\setlength\abovedisplayskip{3pt} %修改公式上行距
\setlength\belowdisplayskip{3pt}  %修改公式下行距
\setlength{\baselineskip}{25pt} %修改行距
\setlength{\parindent}{2em}%首段缩进
\setlength{\bibspacing}{-5pt}
}
%结束设置格式

%开始设置封面
\newcommand{\cover}[7]{
\clearpage
\newgeometry{
left=3.0cm, right=3.0cm, top=3cm, bottom=3cm
}
\newpage\thispagestyle{empty}
\vspace*{0.32cm}

\begin{figure}[h]
\centering
\includegraphics[scale=1.0]{logo/logo.png}
\end{figure}
\vspace{0.17cm}

\thispagestyle{empty}
\begin{center}
{\textbf{\BHeiti\zihao{-0} 本科生毕业设计（论文）}}
\end{center}
\vspace{2.83cm}
\begin{center}
{\textbf{\BHeiti\zihao{-2}{#1}}} 
\end{center}
\vspace*{3cm}
\begin{center}
\hspace{0.04cm}\makebox[0.644\textwidth][s]{\Heiti\zihao{3}\makebox[0.16\textwidth][s]{学院}
\hspace*{22pt}{\Kaiti\zihao{3}{\makebox[0.484\textwidth][l]{#2}}}}\\
\vspace{0.53cm}
\hspace{0.04cm}\makebox[0.644\textwidth][s]{\Heiti\zihao{3}\makebox[0.16\textwidth][s]{专业班级}
\hspace*{22pt}{\Kaiti\zihao{3}{\makebox[0.484\textwidth][l]{#3}}}}\\
\vspace{0.53cm}
\hspace{0.04cm}\makebox[0.644\textwidth][s]{\Heiti\zihao{3}\makebox[0.16\textwidth][s]{学号}
\hspace*{22pt}{\Kaiti\zihao{3}{\makebox[0.484\textwidth][l]{{#4}}}}}\\
\vspace{0.53cm}
\hspace{0.04cm}\makebox[0.644\textwidth][s]{\Heiti\zihao{3}\makebox[0.16\textwidth][s]{姓名}
\hspace*{22pt}{\Kaiti\zihao{3}{\makebox[0.484\textwidth][l]{#5}}}}\\
\vspace{0.53cm}
\hspace{0.04cm}\makebox[0.644\textwidth][s]{\Heiti\zihao{3}\makebox[0.16\textwidth][s]{指导教师}
\hspace*{22pt}{\Kaiti\zihao{3}{\makebox[0.484\textwidth][l]{#6}}}}\\
\end{center}


\vspace{1.6cm}
\begin{center}
{\Heiti\zihao{3} {#7}}
\end{center}

\restoregeometry

\newpage 
}




\newcommand{\flyleafNamesAll}[3]{
\thispagestyle{empty}

\newgeometry{
left=3.0cm, right=3.0cm, top=3cm, bottom=3cm
}


\vspace*{2.15cm}
\begin{center}
{\textbf{\BHeiti\zihao{2} 中国矿业大学（北京）}}\\
\end{center}
\vspace*{0.05cm}
\begin{center}
{\textbf{\BHeiti\zihao{2} 本~~科~~生~~毕~~业~~设~~计~~（~~论~~文~~）}}\\
\end{center}
\vspace*{170pt}



\begin{flushleft}
\begin{center}
\hspace{0.1cm}\makebox[0.89\textwidth][s]{\Songti\zihao{-4}\makebox[0.11\textwidth][s]{中文题目}：
\hspace*{11pt}\underline{\makebox[0.78\textwidth][c]{#1}}}\\
\vspace{0.53cm}
\hspace{0.1cm}\makebox[0.89\textwidth][s]{\Songti\zihao{-4}\makebox[0.11\textwidth][s]{英文题目}：
\hspace*{11pt}\underline{\makebox[0.78\textwidth][c]{#2}}}\\
\vspace{0.53cm}
\hspace{0.1cm}\makebox[0.89\textwidth][s]{\Songti\zihao{-4}\makebox[0.11\textwidth][s]{专题题目}：
\hspace*{11pt}{\Songti\zihao{-4}\underline{\makebox[0.78\textwidth][c]{#3}}}}\\
\vspace{0.53cm}
}



\newcommand{\flyleafNames}[2]{
\thispagestyle{empty}

\newgeometry{
left=3.0cm, right=3.0cm, top=3cm, bottom=3cm
}


\vspace*{2.15cm}
\begin{center}
{\textbf{\BHeiti\zihao{2} 中国矿业大学（北京）}}\\
\end{center}
\vspace*{0.05cm}
\begin{center}
{\textbf{\BHeiti\zihao{2} 本~~科~~生~~毕~~业~~设~~计~~（~~论~~文~~）}}\\
\end{center}
\vspace*{168pt}



\begin{flushleft}
\begin{center}
\hspace{0.1cm}\makebox[0.89\textwidth][s]{\Songti\zihao{-4}\makebox[0.11\textwidth][s]{中文题目}：
\hspace*{11pt}\underline{\makebox[0.78\textwidth][c]{#1}}}\\
\vspace{0.53cm}
\hspace{0.1cm}\makebox[0.89\textwidth][s]{\Songti\zihao{-4}\makebox[0.11\textwidth][s]{英文题目}：
\hspace*{11pt}\underline{\makebox[0.78\textwidth][c]{#2}}}\\
\vspace{0.53cm}
}

\newcommand{\flyleafInformation}[8]{
\hspace{0.1cm}\makebox[0.89\textwidth][s]{\Songti\zihao{-4}\makebox[0.11\textwidth][s]{姓名}：
\hspace*{11pt}\underline{\makebox[0.32\textwidth][c]{#1}}\makebox[0.1\textwidth][s]{学号}：
\hspace*{11pt}\underline{\makebox[0.32\textwidth][c]{#2}}}\\
\vspace{0.53cm}
\hspace{0.1cm}\makebox[0.89\textwidth][s]{\Songti\zihao{-4}\makebox[0.11\textwidth][s]{学院}：
\hspace*{11pt}\underline{\makebox[0.78\textwidth][c]{#3}}}\\
\vspace{0.53cm}
\hspace{0.1cm}\makebox[0.89\textwidth][s]{\Songti\zihao{-4}\makebox[0.11\textwidth][s]{专业}：
\hspace*{11pt}\underline{\makebox[0.32\textwidth][c]{#4}}\makebox[0.1\textwidth][s]{班级}：
\hspace*{11pt}\underline{\makebox[0.32\textwidth][c]{#5}}}\\
\vspace{0.53cm}
\hspace{0.1cm}\makebox[0.89\textwidth][s]{\Songti\zihao{-4}\makebox[0.11\textwidth][s]{指导教师}：
\hspace*{11pt}\underline{\makebox[0.32\textwidth][c]{#6}}\makebox[0.1\textwidth][s]{职称}：
\hspace*{11pt}\underline{\makebox[0.32\textwidth][c]{#7}}}\\
\vspace{0.53cm}
\hspace{0.1cm}\makebox[0.89\textwidth][s]{\Songti\zihao{-4}\makebox[0.11\textwidth][s]{完成日期}：
\hspace*{11pt}\underline{\makebox[0.77\textwidth][c]{#8}}}\\
\end{center}
\end{flushleft}
\restoregeometry
}



%封面设置结束


%开始设置中英文摘要
\newcommand{\cAbstract}[2]{  
 \thispagestyle{empty}
 \section*{摘\quad\quad 要}
 \setlength{\baselineskip}{25pt} %修改行距
#1

\vspace{51pt}

\noindent\textbf{\BHeiti 关键词: }#2

 \newpage
}  %这是中文摘要

\newcommand{\eAbstract}[2]{  
    \thispagestyle{empty}
  
   \section*{\textbf{\eSong ABSTRACT}}
 \setlength{\baselineskip}{25pt} %修改行距
#1
\vspace{51pt}

\noindent\textbf{\eHei Keywords: }#2
  
  \newpage
}  %这是英文摘要
%摘要设置结束

%开始设置定理等环境
\theorembodyfont{\Songti}%定理字体为宋体

%开始写定理等的引用方法
\newcommand\secref[1]{第\textup{\ref{#1}}章}
\newcommand\defref[1]{定义\textup{\ref{#1}}}
\newcommand\thmref[1]{定理\textup{\ref{#1}}}
\newcommand\propref[1]{命题\textup{\ref{#1}}}
\newcommand\corref[1]{推论\textup{\ref{#1}}}
\newcommand\lemref[1]{引理\textup{\ref{#1}}}
\newcommand\rmkref[1]{注\textup{\ref{#1}}}
\newcommand\examref[1]{例\textup{\ref{#1}}}
\newcommand\figref[1]{图\textup{\ref{#1}}}
\newcommand\tabref[1]{表\textup{\ref{#1}}}
%结束写定理等的引用方法

\allowdisplaybreaks[2]
\numberwithin{equation}{section}%设置公式与节对应

\numberwithin{figure}{section}%按节数图

\numberwithin{table}{section}%按节数图

\renewcommand {\thetable} {\thesection{}.\arabic{table}}%设置表题与节对应

\renewcommand {\thefigure} {\thesection{}.\arabic{figure}}%设置图题与节对应

%开始设置图片等标题在下这种情况上下距离
\setlength{\abovecaptionskip}{5pt}
\setlength{\belowcaptionskip}{-15pt}
%结束设置图片等标题在下这种情况上下距离


%开始设置表格标题在上这种情况上下距离
\captionsetup[table]{
  skip =0pt,        % 标题与表格内容的距离
  belowskip =-8pt,   % 标题下方的额外间距
  aboveskip =-1.5pt,   % 标题上方的额外间距
}


\captionsetup[longtable]{
  skip = 0pt,        % 标题与表格内容的距离
  belowskip = -8pt,   % 标题下方的额外间距
  aboveskip = -1.1pt,   % 标题上方的额外间距
}
%结束设置表格标题在上这种情况上下距离


%开始设置表格图表等标题字体大小格式
\DeclareCaptionFormat{myformat}{\fontsize{10.5pt}{25pt}\BSongti\bfseries#1#2#3}
\captionsetup{format=myformat,labelsep=quad}
%结束设置表格图表等标题字体大小

%开始设置表格内部字体大小格式
%这是普通表改字体大小
\newenvironment{smallTabular}
  {\fontsize{10.5pt}{12pt}\selectfont\begin{tabular}}
  {\end{tabular}}
  
  
  %这是普通表改字体大小
\newenvironment{smallLongtable}
  {\fontsize{10.5pt}{12pt}\selectfont\begin{longtable}}
  {\end{longtable}}
%结束设置表格内部字体大小格式






%开始翻页表格
% 续表标记定义
\makeatletter
\newcommand{\continuedtable}{%
    \multicolumn{\LT@cols}{r}{续表\thetable}%
}
\makeatother

% 定义表头设置
\xpretocmd{\LT@array}{%
    \setcounter{LT@tables}{\value{table}}%
    \stepcounter{table}%
    \renewcommand{\LT@entry}[2]{##2}%
}{}{}

%结束翻页表格


\newcommand{\tabincell}[2]{\begin{tabular}{@{}#1@{}}#2\end{tabular}}  %表格单元格换行


\theorempreskip{-15pt}%让两个挨着的定理之间间距正确
\theorempostskip{0pt}%让两个挨着的定理之间间距正确

\newtheorem{theorem}{\hskip 2em 定理}[section]
\newtheorem{proposition}{\hskip 2em 命题}[section]
\newtheorem{definition}{\hskip 2em 定义}[section]
\newtheorem{example}{\hskip 2em 例}[section]
\newtheorem{lemma}{\hskip 2em 引理}[section]
\newtheorem{corollary}{\hskip 2em 推论}[section]
\newtheorem{remark}{\hskip 2em 注}[section]
\newtheorem*{solution}{\hskip 2em 解:}
{\theoremsymbol{\mbox{$\Box$}}
\newtheorem*{proof}{\hskip 2em 证明：}}
%结束设置定理等环境

%开始设置目录
\renewcommand\contentsname{\vspace{-15pt}\centerline{\textbf{\BHeiti\fontsize{15pt}{25pt}目\hspace{30pt}录}}\vspace{-32.5pt}}
\titlecontents{section}[0cm]{\BSongti\fontsize{10.5pt}{15.5pt}\bfseries}{\contentspush{\thecontentslabel\ \hspace{0.5em}}}{\BSongti\fontsize{10.7pt}{20pt}\bfseries}{\titlerule*[3pt]{$\boldsymbol{.}$}\hspace{-0.3em}\contentspage}%调整目录中节格式，这里是参考文献与数字对齐的情况
\titlecontents{subsection}[1.4cm]{\Songti\fontsize{10.5pt}{15.5pt}\mdseries}{\contentslabel{2em}\hspace{0.5em}}{}{\titlerule*[3pt]{.}\hspace{-0.3em}\contentspage}%调整目录中子节的格式，这里用\mdseries是为了让数字与汉字大小保持一致
\titlecontents{subsubsection}[2.6cm]{\Songti\fontsize{10.5pt}{15.5pt}\mdseries}{\contentslabel{3em}}{}{\titlerule*[3pt]{$.$}\hspace{-0.3em}\contentspage}%调整目录中子子节的格式，这里用\mdseries是为了让数字与汉字大小保持一致
\fancypagestyle{noheader}{
    \fancyhf{} % 清除所有页眉和页脚
    \renewcommand{\headrulewidth}{0pt} % 去掉页眉下划线
}
%结束设置目录


%开始设置章节字体和间距
\titleformat{\section}{\centering\BHeiti\fontsize{15pt}{27pt}\bfseries}{\textsf{\thesection}}{1em}{}%设置章节名字体
\titlespacing*{\section} {0pt}{26.5pt}{18pt}%设置章节的左距离、段前距、段间距
\titleformat{\subsection}{\Heiti\fontsize{14pt}{14pt}}{\textsf{\thesubsection}}{1em}{}
\titlespacing*{\subsection} {0pt}{11pt}{8pt}%调整子章节间距
\titleformat{\subsubsection}{\BSongti\fontsize{12pt}{19.5pt}\bfseries}{{\thesubsubsection}}{1em}{}
\titlespacing*{\subsubsection} {0pt}{8pt}{6.5pt}
%结束设置章节字体和间距



%开始设置参考文献
\makeatletter
\renewcommand{\@biblabel}[1]{\hspace{8pt}[#1]\hfill}
\makeatother
\renewcommand\refname{
\vspace{-15pt}
    \hspace{-13.8cm}\textbf{\BHeiti\fontsize{15pt}{25pt}{参考文献}}
%与下方距离
}
%\renewcommand\bibnumfmt[1]{\quad［#1］\hfill}
\bibliographystyle{gbt7714-unsrt}
\endinput
%结束设置参考文献