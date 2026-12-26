<?xml version="1.0" encoding="UTF-8"?>
<!-- Person B : validité de la grille (flotte + contacts) -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template match="/">
    <xsl:for-each select="grille/flotte/*/case">
      <xsl:variable name="id" select="../@id"/>
      <xsl:variable name="col" select="string-length(substring-before('ABCDEFGHIJ', @col)) + 1"/>
      <xsl:variable name="ligne" select="@ligne"/>
      <xsl:variable name="nom" select="concat(@col, @ligne)"/>

      <xsl:value-of select="$id"/>
      <xsl:text> </xsl:text>
      <xsl:value-of select="$nom"/>
      <xsl:text> : colonne </xsl:text>
      <xsl:value-of select="$col"/>
      <xsl:text>, ligne </xsl:text>
      <xsl:value-of select="$ligne"/>
      <xsl:text>, cases des autres bateaux : </xsl:text>
      <xsl:value-of select="count(/grille/flotte/*[@id != $id]/case)"/>
      <xsl:text>&#10;</xsl:text>
    </xsl:for-each>
  </xsl:template>
</xsl:stylesheet>