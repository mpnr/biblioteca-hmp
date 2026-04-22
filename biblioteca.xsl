<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>
    
    <xsl:template match="/">
        <html>
            <head>
                <title>Biblioteca</title>
                <style>
                    body {
                        font-family: Arial, sans-serif;
                        margin: 30px;
                        background-color: #f8f8f8;
                        color: #222;
                    }

                    h1, h2 {
                        color: #2c3e50;
                    }

                    table {
                        width: 100%;
                        border-collapse: collapse;
                        background-color: white;
                        margin-bottom: 40px;
                    }

                    th, td {
                        border: 1px solid #bbb;
                        padding: 10px;
                        text-align: left;
                    }

                    th {
                        background-color: #dfe6e9;
                    }

                    tr:nth-child(even) {
                        background-color: #f2f2f2;
                    }

                    a {
                        text-decoration: none;
                        color: #0066cc;
                        font-weight: bold;
                    }

                    a:hover {
                        text-decoration: underline;
                    }

                    .ficha {
                        background-color: white;
                        border: 1px solid #ccc;
                        padding: 20px;
                        margin-bottom: 25px;
                        border-radius: 8px;
                        box-shadow: 2px 2px 8px rgba(0,0,0,0.08);
                    }

                    .campo {
                        font-weight: bold;
                        color: #34495e;
                    }

                    .volver {
                        display: inline-block;
                        margin-top: 15px;
                        font-size: 0.9em;
                    }
                </style>
            </head>
            <body>

                <h1 id="inicio">Biblioteca</h1>

                <h2>Índice de libros</h2>
                <table>
                    <tr>
                        <th>Título</th>
                        <th>Autor</th>
                    </tr>
                    <xsl:for-each select="biblioteca/libro">
                        <tr>
                            <td>
                                <a href="#{@id}">
                                    <xsl:value-of select="titulo"/>
                                </a>
                            </td>
                            <td>
                                <xsl:value-of select="autor"/>
                            </td>
                        </tr>
                    </xsl:for-each>
                </table>

                <h2>Fichas detalladas</h2>
                <xsl:for-each select="biblioteca/libro">
                    <div class="ficha" id="{@id}">
                        <p><span class="campo">ID:</span> <xsl:value-of select="@id"/></p>
                        <p><span class="campo">Título:</span> <xsl:value-of select="titulo"/></p>
                        <p><span class="campo">Autor:</span> <xsl:value-of select="autor"/></p>
                        <p><span class="campo">Año:</span> <xsl:value-of select="año"/></p>
                        <p><span class="campo">Páginas:</span> <xsl:value-of select="paginas"/></p>
                        <p><span class="campo">Sinopsis:</span> <xsl:value-of select="sinopsis"/></p>
                        <a class="volver" href="#inicio">Volver arriba</a>
                    </div>
                </xsl:for-each>

            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>