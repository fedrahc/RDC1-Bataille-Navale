<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns="http://www.w3.org/2000/svg">

    <xsl:variable name="taille" select="40"/>

    <xsl:template name="dessiner-grille">
        <rect x="0" y="0" width="400" height="400" style="fill: #EBF5FB; stroke: #1B4F72; stroke-width: 2;"/>

        <!-- Lettres (verticales) -->
        <text x="20" y="-10" text-anchor="middle" style="font-family: sans-serif; font-size: 16; fill: #1B4F72;">A</text>
        <text x="60" y="-10" text-anchor="middle" style="font-family: sans-serif; font-size: 16; fill: #1B4F72;">B</text>
        <text x="100" y="-10" text-anchor="middle" style="font-family: sans-serif; font-size: 16; fill: #1B4F72;">C</text>
        <text x="140" y="-10" text-anchor="middle" style="font-family: sans-serif; font-size: 16; fill: #1B4F72;">D</text>
        <text x="180" y="-10" text-anchor="middle" style="font-family: sans-serif; font-size: 16; fill: #1B4F72;">E</text>
        <text x="220" y="-10" text-anchor="middle" style="font-family: sans-serif; font-size: 16; fill: #1B4F72;">F</text>
        <text x="260" y="-10" text-anchor="middle" style="font-family: sans-serif; font-size: 16; fill: #1B4F72;">G</text>
        <text x="300" y="-10" text-anchor="middle" style="font-family: sans-serif; font-size: 16; fill: #1B4F72;">H</text>
        <text x="340" y="-10" text-anchor="middle" style="font-family: sans-serif; font-size: 16; fill: #1B4F72;">I</text>
        <text x="380" y="-10" text-anchor="middle" style="font-family: sans-serif; font-size: 16; fill: #1B4F72;">J</text>

        <!-- chiffres (horizontales)-->
        <text x="-15" y="25" text-anchor="middle" style="font-family: sans-serif; font-size: 16; fill: #1B4F72;">1</text>
        <text x="-15" y="65" text-anchor="middle" style="font-family: sans-serif; font-size: 16; fill: #1B4F72;">2</text>
        <text x="-15" y="105" text-anchor="middle" style="font-family: sans-serif; font-size: 16; fill: #1B4F72;">3</text>
        <text x="-15" y="145" text-anchor="middle" style="font-family: sans-serif; font-size: 16; fill: #1B4F72;">4</text>
        <text x="-15" y="185" text-anchor="middle" style="font-family: sans-serif; font-size: 16; fill: #1B4F72;">5</text>
        <text x="-15" y="225" text-anchor="middle" style="font-family: sans-serif; font-size: 16; fill: #1B4F72;">6</text>
        <text x="-15" y="265" text-anchor="middle" style="font-family: sans-serif; font-size: 16; fill: #1B4F72;">7</text>
        <text x="-15" y="305" text-anchor="middle" style="font-family: sans-serif; font-size: 16; fill: #1B4F72;">8</text>
        <text x="-15" y="345" text-anchor="middle" style="font-family: sans-serif; font-size: 16; fill: #1B4F72;">9</text>
        <text x="-15" y="385" text-anchor="middle" style="font-family: sans-serif; font-size: 16; fill: #1B4F72;">10 </text>

        <!-- colonnes -->
        <line x1="40"  y1="0" x2="40"  y2="400" style="stroke: #1B4F72; stroke-width: 1;"/>
        <line x1="80"  y1="0" x2="80"  y2="400" style="stroke: #1B4F72; stroke-width: 1;"/>
        <line x1="120" y1="0" x2="120" y2="400" style="stroke: #1B4F72; stroke-width: 1;"/>
        <line x1="160" y1="0" x2="160" y2="400" style="stroke: #1B4F72; stroke-width: 1;"/>
        <line x1="200" y1="0" x2="200" y2="400" style="stroke: #1B4F72; stroke-width: 1;"/>
        <line x1="240" y1="0" x2="240" y2="400" style="stroke: #1B4F72; stroke-width: 1;"/>
        <line x1="280" y1="0" x2="280" y2="400" style="stroke: #1B4F72; stroke-width: 1;"/>
        <line x1="320" y1="0" x2="320" y2="400" style="stroke: #1B4F72; stroke-width: 1;"/>
        <line x1="360" y1="0" x2="360" y2="400" style="stroke: #1B4F72; stroke-width: 1;"/>

        <!-- lignes -->
        <line x1="0" y1="40"  x2="400" y2="40"  style="stroke: #1B4F72; stroke-width: 1;"/>
        <line x1="0" y1="80"  x2="400" y2="80"  style="stroke: #1B4F72; stroke-width: 1;"/>
        <line x1="0" y1="120" x2="400" y2="120" style="stroke: #1B4F72; stroke-width: 1;"/>
        <line x1="0" y1="160" x2="400" y2="160" style="stroke: #1B4F72; stroke-width: 1;"/>
        <line x1="0" y1="200" x2="400" y2="200" style="stroke: #1B4F72; stroke-width: 1;"/>
        <line x1="0" y1="240" x2="400" y2="240" style="stroke: #1B4F72; stroke-width: 1;"/>
        <line x1="0" y1="280" x2="400" y2="280" style="stroke: #1B4F72; stroke-width: 1;"/>
        <line x1="0" y1="320" x2="400" y2="320" style="stroke: #1B4F72; stroke-width: 1;"/>
        <line x1="0" y1="360" x2="400" y2="360" style="stroke: #1B4F72; stroke-width: 1;"/>

        <!-- les cases des bateaux -->
        <xsl:for-each select="flotte/*/case">
            <xsl:variable name="x" select="string-length(substring-before('ABCDEFGHIJ', @col)) * $taille"/>
            <xsl:variable name="y" select="(@ligne - 1) * $taille"/>

            <rect x="{$x}" y="{$y}" width="{$taille}" height="{$taille}"
                style="fill: #5c40db; stroke: #1B4F72; stroke-width: 1;"/>
        </xsl:for-each>
    
        <!-- les tirs -->
        <xsl:for-each select="tirs/tir">
            <xsl:variable name="c" select="@col"/>
            <xsl:variable name="l" select="@ligne"/>
            <xsl:variable name="x" select="string-length(substring-before('ABCDEFGHIJ', $c)) * $taille"/>
            <xsl:variable name="y" select="($l - 1) * $taille"/>

        <xsl:choose>
            <!-- Cas 1 (bon tir): Le tir correspond à une case de bateau -> CROIX ROUGE -->
            <xsl:when test="/grille/flotte/*/case[@col = $c and @ligne = $l]">
                <line x1="{$x + 8}" y1="{$y + 8}" x2="{$x + 32}" y2="{$y + 32}"
                    style="stroke: #E74C3C; stroke-width: 4;"/>
                <line x1="{$x + 32}" y1="{$y + 8}" x2="{$x + 8}" y2="{$y + 32}"
                    style="stroke: #E74C3C; stroke-width: 4;"/>
            </xsl:when>
            <!-- Cas 2 (mauvais tir): Tir à l'eau -> CROIX GRISE -->
            <xsl:otherwise>
                <line x1="{$x + 10}" y1="{$y + 10}" x2="{$x + 30}" y2="{$y + 30}"
                    style="stroke: #85929E; stroke-width: 2;"/>
                <line x1="{$x + 30}" y1="{$y + 10}" x2="{$x + 10}" y2="{$y + 30}"
                    style="stroke: #85929E; stroke-width: 2;"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:for-each>
    </xsl:template>

</xsl:stylesheet>