<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns="http://www.w3.org/2000/svg">

    <xsl:output method="xml" indent="yes" encoding="UTF-8"/>

    <xsl:include href="validation.xsl"/>
    <xsl:include href="svg_grille.xsl"/>
    <xsl:include href="statut_jeu.xsl"/>

    <xsl:template match="/grille">
        <xsl:variable name="estValide">
            <xsl:call-template name="est-grille-valide"/>
        </xsl:variable>

        <svg viewBox="0 0 900 550" width="900" height="550">
            <g id="grille-svg" transform="translate(40, 40)">
                <xsl:call-template name="dessiner-grille"/>
            </g>

            <g id="panneau-info" transform="translate(500, 40)">
                <xsl:choose>
                    <xsl:when test="$estValide = 'true'">
                        <xsl:call-template name="afficher-statut-jeu"/>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:call-template name="afficher-erreurs-validation"/>
                    </xsl:otherwise>
                </xsl:choose>
            </g>
        </svg>
    </xsl:template>

</xsl:stylesheet>
