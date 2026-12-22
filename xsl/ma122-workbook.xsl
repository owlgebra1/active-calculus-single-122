<?xml version="1.0" encoding="UTF-8" ?>
<!-- **********************************************************************-->
<!-- Copyright 2012-2025                                                   -->
<!-- Matthew Boelkins                                                      -->
<!--                                                                       -->
<!-- This file is part of Active Calculus.                                 -->
<!--                                                                       -->
<!-- Permission is granted to copy, distribute and/or modify this document -->
<!-- under the terms of the Creative Commons BY-SA license.  The work      -->
<!-- may be used for free by any party so long as attribution is given to  -->
<!-- the author(s), the work and its derivatives are used in the spirit of -->
<!-- "share and share alike".  All trademarks are the registered marks of  -->
<!-- their respective owners.                                              -->
<!-- **********************************************************************-->
 
<!-- Conveniences for classes of similar elements -->
<!DOCTYPE xsl:stylesheet [
    <!ENTITY % entities SYSTEM "entities.ent">
    %entities;
]>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0"
    xmlns:pi="http://pretextbook.org/2020/pretext/internal"
>

<!-- MA 122 workbook: same look as the activities workbook, without blank pages -->
<xsl:import href="./acs-activity-workbook.xsl" />

<xsl:output method="text" />

<!-- Start each activity on the next page, not the next right-hand page -->
<xsl:template match="&PROJECT-LIKE;" mode="tcb-style">
    <xsl:text>enhanced,frame hidden,interior hidden, sharp corners,&#xa;</xsl:text>
    <xsl:text>boxrule=0pt,borderline west={3pt}{0pt}{ActiveBlue}, &#xa;</xsl:text>
    <xsl:text>runintitlestyle, blockspacingstyle, after title={\ifnum\spacefactor&gt;1000\else.\fi\space}, &#xa;</xsl:text>
    <xsl:text>colback=white,&#xa;</xsl:text>
    <xsl:text>coltitle=black,before upper app={\setparstyle},after={\clearpage}</xsl:text>
</xsl:template>

<!-- Chapters and front matter also open on the next page -->
<xsl:param name="latex.preamble.late">
    <xsl:value-of select="$latex.preamble.late.common" />
    <xsl:text>\let\cleardoublepage\clearpage&#xa;</xsl:text>
    <xsl:text>%% number appendices "Appendix 1" with sections "A1.1"&#xa;</xsl:text>
    <xsl:text>\makeatletter\g@addto@macro\appendix{\renewcommand{\thechapter}{\arabic{chapter}}\renewcommand{\thesection}{A\thechapter.\arabic{section}}}\makeatother&#xa;</xsl:text>
    <xsl:text>%% symbols on calculator keys and menus&#xa;</xsl:text>
    <xsl:text>\usepackage{newunicodechar}&#xa;</xsl:text>
    <xsl:text>\newunicodechar{▶}{\ensuremath{\blacktriangleright}}&#xa;</xsl:text>
    <xsl:text>\newunicodechar{Θ}{\ensuremath{\Theta}}&#xa;</xsl:text>
    <xsl:text>\newunicodechar{Δ}{\ensuremath{\Delta}}&#xa;</xsl:text>
    <xsl:text>\newunicodechar{∫}{\ensuremath{\smallint}}&#xa;</xsl:text>
    <xsl:text>%% do not split a short question across two pages&#xa;</xsl:text>
    <xsl:text>\makeatletter\AtBeginDocument{\clubpenalty=10000\@clubpenalty=10000\widowpenalty=10000}\makeatother&#xa;</xsl:text>
</xsl:param>

<!-- Keep each question on the same page as its answer space -->
<xsl:template match="*" mode="workspace">
    <xsl:variable name="vertical-space">
        <xsl:apply-templates select="." mode="sanitize-workspace"/>
    </xsl:variable>
    <xsl:if test="not($vertical-space = '')">
        <xsl:text>\par\nopagebreak\rule{\workspacestrutwidth}{</xsl:text>
        <xsl:value-of select="$vertical-space"/>
        <xsl:text>}%&#xa;</xsl:text>
    </xsl:if>
</xsl:template>

<!-- Cover without a blank page behind it -->
<xsl:template name="front-cover">
    <xsl:if test="$b-has-latex-front-cover">
        <xsl:text>\setcounter{page}{0}%&#xa;</xsl:text>
        <xsl:text>\includepdf[noautoscale=false]{</xsl:text>
        <xsl:value-of select="$latex-front-cover-filename"/>
        <xsl:text>}%&#xa;</xsl:text>
    </xsl:if>
</xsl:template>

<!-- No half-title page, and no blank page behind it -->
<xsl:template match="book" mode="half-title-ad-card" />

<!-- Show the calculator's reciprocal key with a true superscript -->
<xsl:template match="kbd[@name = 'inverse']">
    <xsl:text>\kbd{\ensuremath{x^{-1}}}</xsl:text>
</xsl:template>

</xsl:stylesheet>
