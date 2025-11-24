<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ page import="java.util.Date" %>
<html>
<head>
    <title>JSTL Formatting Demo</title>
</head>
<body>
    <h2>JSTL Formatting Теги (50%)</h2>

    <c:set var="now" value="<%= new Date() %>"/>
    <c:set var="salary" value="12345.6789"/>

    <!-- formatDate -->
    <h3>Форматирование дат:</h3>
    <p>Полная дата: <fmt:formatDate value="${now}" type="both" dateStyle="full" timeStyle="full"/></p>
    <p>Короткая дата: <fmt:formatDate value="${now}" type="date" dateStyle="short"/></p>
    <p>Время: <fmt:formatDate value="${now}" type="time" timeStyle="medium"/></p>
    <p>Кастомный формат: <fmt:formatDate value="${now}" pattern="dd.MM.yyyy HH:mm:ss"/></p>

    <!-- formatNumber -->
    <h3>Форматирование чисел:</h3>
    <p>Зарплата: <fmt:formatNumber value="${salary}" type="currency" currencyCode="RUB"/></p>
    <p>Процент: <fmt:formatNumber value="0.75" type="percent"/></p>
    <p>С группировкой: <fmt:formatNumber value="1234567.89" groupingUsed="true"/></p>
    <p>Макс. 2 знака: <fmt:formatNumber value="${salary}" maxFractionDigits="2"/></p>

    <!-- parseDate, parseNumber -->
    <h3>Парсинг:</h3>
    <fmt:parseDate value="15.12.2023" pattern="dd.MM.yyyy" var="parsedDate"/>
    <p>Распарсенная дата: <fmt:formatDate value="${parsedDate}" pattern="yyyy-MM-dd"/></p>

    <fmt:parseNumber value="1,234.56" pattern="#,##0.00" var="parsedNumber"/>
    <p>Распарсенное число: <fmt:formatNumber value="${parsedNumber}" type="currency"/></p>

    <!-- setLocale, timeZone -->
    <h3>Локализация и временные зоны:</h3>
    <fmt:setLocale value="en_US"/>
    <p>US формат: <fmt:formatNumber value="${salary}" type="currency"/></p>

    <fmt:setLocale value="ru_RU"/>
    <p>RU формат: <fmt:formatNumber value="${salary}" type="currency"/></p>

    <fmt:timeZone value="GMT">
        <p>GMT время: <fmt:formatDate value="${now}" type="both"/></p>
    </fmt:timeZone>

    <!-- setTimeZone -->
    <fmt:setTimeZone value="America/New_York" var="nyTime"/>
    <p>NY время: <fmt:formatDate value="${now}" timeZone="${nyTime}" type="both"/></p>

    <!-- message -->
    <h3>Интернационализация:</h3>
    <fmt:setBundle basename="messages" var="messageBundle"/>
    <p>Пример сообщения: <fmt:message key="welcome.message" bundle="${messageBundle}">
        <fmt:param value="${username}"/>
    </fmt:message></p>
</body>
</html>