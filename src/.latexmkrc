#!/usr/bin/env perl
$latex         = 'uplatex -synctex=1 -halt-on-error -file-line-error %O %S';
$bibtex        = 'upbibtex %O %B';
$biber         = 'biber --bblencoding=utf8 -u -U --output_safechars %O %B';
$dvipdf        = 'dvipdfmx %O -o %D %S';
$makeindex     = 'mendex %O -o %D %S';
$max_repeat    = 5;
$pdf_mode      = 3;  # 3 = dvipdfmx
