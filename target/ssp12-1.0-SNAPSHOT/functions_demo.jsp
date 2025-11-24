<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<html>
<head>
    <title>JSTL Functions Demo</title>
</head>
<body>
    <h2>JSTL Functions Теги (50%)</h2>

    <c:set var="text" value="   Hello World from JSTL Functions   "/>
    <c:set var="sentence" value="The quick brown fox jumps over the lazy dog"/>
    <c:set var="csvData" value="Java,JSP,Servlet,Spring,Hibernate"/>
    <c:set var="htmlText" value="<script>alert('test')</script>"/>
    <c:set var="longText" value="This is a very long text that needs to be truncated"/>

    <!-- contains, containsIgnoreCase -->
    <h3>Поиск в строках:</h3>
    <p>Содержит 'World': ${fn:contains(text, 'World')}</p>
    <p>Содержит 'world' (ignore case): ${fn:containsIgnoreCase(text, 'world')}</p>
    <p>Начинается с 'Hello': ${fn:startsWith(text, 'Hello')}</p>
    <p>Заканчивается на 'Functions': ${fn:endsWith(text, 'Functions')}</p>

    <!-- length, trim -->
    <h3>Длина и обрезка:</h3>
    <p>Длина исходной строки: ${fn:length(text)}</p>
    <p>Длина после trim: ${fn:length(fn:trim(text))}</p>
    <p>Обрезанная строка: '${fn:trim(text)}'</p>

    <!-- substring, substringBefore, substringAfter -->
    <h3>Подстроки:</h3>
    <p>Подстрока (7-12): '${fn:substring(text, 7, 12)}'</p>
    <p>До 'World': '${fn:substringBefore(text, 'World')}'</p>
    <p>После 'Hello': '${fn:substringAfter(text, 'Hello')}'</p>

    <!-- split, join -->
    <h3>Разделение и объединение:</h3>
    <c:set var="words" value="${fn:split(sentence, ' ')}"/>
    <p>Слова в предложении: 
        <c:forEach var="word" items="${words}">
            [${word}]
        </c:forEach>
    </p>
    <p>Объединение через '-': ${fn:join(words, '-')}</p>

    <!-- replace -->
    <h3>Замена:</h3>
    <p>Замена 'o' на '0': ${fn:replace(sentence, 'o', '0')}</p>
    <p>Замена 'fox' на 'cat': ${fn:replace(sentence, 'fox', 'cat')}</p>

    <!-- toUpperCase, toLowerCase -->
    <h3>Регистр:</h3>
    <p>Верхний регистр: ${fn:toUpperCase(text)}</p>
    <p>Нижний регистр: ${fn:toLowerCase(text)}</p>

    <!-- indexOf -->
    <h3>Поиск позиции:</h3>
    <p>Позиция 'brown': ${fn:indexOf(sentence, 'brown')}</p>
    <p>Позиция 'fox': ${fn:indexOf(sentence, 'fox')}</p>

    <!-- escapeXml -->
    <h3>Экранирование XML:</h3>
    <p>Без экранирования: ${htmlText}</p>
    <p>С экранированием: ${fn:escapeXml(htmlText)}</p>

    <!-- Пример комбинирования функций -->
    <h3>Комбинирование функций:</h3>
    <c:set var="complexText" value="   JavaScript, Python, Java, C++   "/>
    <p>Оригинал: '${complexText}'</p>
    <p>Обработанная: '${fn:toUpperCase(fn:trim(fn:replace(complexText, 'Java', 'JAVA')))}'</p>

    <!-- Проверка пустых строк -->
    <h3>Проверки:</h3>
    <c:set var="emptyString" value=""/>
    <c:set var="nullString" value="${null}"/>
    <c:set var="spacesString" value="   "/>
    
    <p>emptyString пустая: ${fn:length(emptyString) == 0}</p>
    <p>nullString пустая: ${fn:length(nullString) == 0}</p>
    <p>spacesString после trim: ${fn:length(fn:trim(spacesString)) == 0}</p>
</body>
</html>