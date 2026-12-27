<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns="http://www.w3.org/2000/svg">

    <xsl:template name="afficher-statut-jeu">

    <!-- compter les coups à l'eau -->
        <xsl:variable name="tirsEau">
            <xsl:for-each select="tirs/tir">
                <xsl:variable name="c" select="@col"/>
                <xsl:variable name="l" select="@ligne"/>
                <xsl:if test="not(/grille/flotte/*/case[@col = $c and @ligne = $l])">x</xsl:if>
            </xsl:for-each>
        </xsl:variable>

        <xsl:variable name="nbTirsEau" select="string-length($tirsEau)"/>

        <!-- compter le nbr total de cases de bateaux touchées (pour savoir si la partie est terminée) -->
        <xsl:variable name="totalCases" select="count(flotte/*/case)"/>
        <xsl:variable name="totalToucheesStr">
            <xsl:for-each select="flotte/*/case">
                <xsl:variable name="c" select="@col"/>
                <xsl:variable name="l" select="@ligne"/>
                <xsl:if test="/grille/tirs/tir[@col = $c and @ligne = $l]">x</xsl:if>
            </xsl:for-each>
        </xsl:variable>

        <xsl:variable name="totalTouchees" select="string-length($totalToucheesStr)"/>

        <!-- Titre -->
        <text x="0" y="25" style="font-family: sans-serif; font-size: 20; font-weight: bold; fill: #1B4F72;">
            Statut de la partie
        </text>

        <!-- État global : Partie terminée ou en cours -->
        <xsl:choose>
            <xsl:when test="$totalCases &gt; 0 and $totalTouchees = $totalCases">
                <text x="0" y="55" style="font-family: sans-serif; font-size: 16; font-weight: bold; fill: #C0392B;">
                    Partie terminée ! (Tous les navires sont coulés)
                </text>
            </xsl:when>
            <xsl:otherwise>
                <text x="0" y="55" style="font-family: sans-serif; font-size: 15; font-weight: bold; fill: #27AE60;">
                    Grille valide — Partie en cours
                </text>
            </xsl:otherwise>
        </xsl:choose>

        <!-- Coups à l'eau -->
        <text x="0" y="90" style="font-family: sans-serif; font-size: 15; fill: #1B4F72;">
            Coups à l'eau : <xsl:value-of select="$nbTirsEau"/>
        </text>

    <!-- liste des navires-->
        <!-- touché coulés-->
        <text x="0" y="130" style="font-family: sans-serif; font-size: 15; fill: #1B4F72;">
            <tspan x="0" dy="0" style="font-weight: bold; fill: #C0392B;">Navires touchés-coulés :</tspan>
            <xsl:for-each select="flotte/*">
                <xsl:variable name="nbTotal" select="count(case)"/>
                <xsl:variable name="toucheesStr">
                    <xsl:for-each select="case">
                        <xsl:variable name="c" select="@col"/>
                        <xsl:variable name="l" select="@ligne"/>
                        <xsl:if test="/grille/tirs/tir[@col = $c and @ligne = $l]">x</xsl:if>
                    </xsl:for-each>
                </xsl:variable>
                <xsl:variable name="nbTouchees" select="string-length($toucheesStr)"/>

                <xsl:if test="$nbTotal &gt; 0 and $nbTouchees = $nbTotal">
                    <tspan x="15" dy="22" style="fill: #C0392B;">
                        - <xsl:value-of select="@id"/> (<xsl:value-of select="name()"/>)
                    </tspan>
                </xsl:if>
            </xsl:for-each>

            <!--touchés-->
            <tspan x="0" dy="35" style="font-weight: bold; fill: #D35400;">Navires touchés :</tspan>
            <xsl:for-each select="flotte/*">
                <xsl:variable name="nbTotal" select="count(case)"/>
                <xsl:variable name="toucheesStr">
                    <xsl:for-each select="case">
                        <xsl:variable name="c" select="@col"/>
                        <xsl:variable name="l" select="@ligne"/>
                        <xsl:if test="/grille/tirs/tir[@col = $c and @ligne = $l]">x</xsl:if>
                    </xsl:for-each>
                </xsl:variable>
                <xsl:variable name="nbTouchees" select="string-length($toucheesStr)"/>

                <xsl:if test="$nbTouchees &gt; 0 and $nbTouchees &lt; $nbTotal">
                    <tspan x="15" dy="22" style="fill: #D35400;">
                        - <xsl:value-of select="@id"/> (<xsl:value-of select="name()"/> : <xsl:value-of select="$nbTouchees"/>/<xsl:value-of select="$nbTotal"/>)
                    </tspan>
                </xsl:if>
            </xsl:for-each>
        </text>
    </xsl:template>

</xsl:stylesheet>