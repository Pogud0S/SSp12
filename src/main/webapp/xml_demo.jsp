<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="x" uri="jakarta.tags.xml" %>
<html>
<head>
    <title>JSTL XML Demo</title>
    <style>
        .book { border: 1px solid #ccc; margin: 10px; padding: 10px; }
        .title { font-weight: bold; color: #333; }
        .author { color: #666; }
        .price { color: green; }
    </style>
</head>
<body>
    <h2>JSTL XML Теги (50%)</h2>

    <!-- parse -->
    <c:set var="xmlData">
        <books>
            <book id="1">
                <title>Java Programming</title>
                <author>James Gosling</author>
                <price>49.99</price>
                <category>Programming</category>
            </book>
            <book id="2">
                <title>Spring Framework</title>
                <author>Rod Johnson</author>
                <price>39.99</price>
                <category>Framework</category>
            </book>
            <book id="3">
                <title>JSP and Servlets</title>
                <author>Jason Hunter</author>
                <price>29.99</price>
                <category>Web</category>
            </book>
        </books>
    </c:set>

    <x:parse xml="${xmlData}" var="parsedXml"/>

    <!-- out -->
    <h3>Парсинг XML:</h3>
    <x:out select="$parsedXml/books/book[1]/title"/>

    <!-- if -->
    <h3>Дорогие книги (price > 35):</h3>
    <x:if select="$parsedXml/books/book[price > 35]">
        <p>Есть дорогие книги</p>
    </x:if>

    <!-- forEach -->
    <h3>Все книги:</h3>
    <x:forEach select="$parsedXml/books/book" var="book">
        <div class="book">
            <div class="title"><x:out select="$book/title"/></div>
            <div class="author">Автор: <x:out select="$book/author"/></div>
            <div class="price">Цена: $<x:out select="$book/price"/></div>
            <div>Категория: <x:out select="$book/category"/></div>
        </div>
    </x:forEach>

    <!-- choose, when, otherwise -->
    <h3>Книги по категориям:</h3>
    <x:forEach select="$parsedXml/books/book" var="book">
        <div class="book">
            <x:choose>
                <x:when select="$book/category = 'Programming'">
                    <span style="color: red;">PROG: </span>
                </x:when>
                <x:when select="$book/category = 'Framework'">
                    <span style="color: blue;">FRAMEWORK: </span>
                </x:when>
                <x:otherwise>
                    <span style="color: green;">OTHER: </span>
                </x:otherwise>
            </x:choose>
            <x:out select="$book/title"/>
        </div>
    </x:forEach>

    <!-- set -->
    <x:set var="firstBook" select="$parsedXml/books/book[1]"/>
    <h3>Первая книга (через set):</h3>
    <p>Название: <x:out select="$firstBook/title"/></p>
    <p>Автор: <x:out select="$firstBook/author"/></p>

    <!-- transform -->
    <c:set var="xslt">
        <?xml version="1.0"?>
        <xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
            <xsl:template match="/">
                <html>
                    <body>
                        <h2>Books (XSLT Transform)</h2>
                        <table border="1">
                            <tr>
                                <th>Title</th>
                                <th>Author</th>
                                <th>Price</th>
                            </tr>
                            <xsl:for-each select="books/book">
                                <tr>
                                    <td><xsl:value-of select="title"/></td>
                                    <td><xsl:value-of select="author"/></td>
                                    <td>$<xsl:value-of select="price"/></td>
                                </tr>
                            </xsl:for-each>
                        </table>
                    </body>
                </html>
            </xsl:template>
        </xsl:stylesheet>
    </c:set>

    <h3>XSLT преобразование:</h3>
    <x:transform xml="${xmlData}" xslt="${xslt}"/>
</body>
</html>