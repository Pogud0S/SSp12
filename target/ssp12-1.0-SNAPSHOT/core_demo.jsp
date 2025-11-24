<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>JSTL Core Demo</title>
</head>
<body>
    <h2>JSTL Core Теги (80%)</h2>

    <!-- set, out -->
    <c:set var="username" value="Иван Петров" scope="session"/>
    <p>Имя пользователя: <c:out value="${username}"/></p>

    <!-- if -->
    <c:if test="${not empty username}">
        <p>Пользователь авторизован: <c:out value="${username}"/></p>
    </c:if>

    <!-- choose, when, otherwise -->
    <c:set var="role" value="admin"/>
    <c:choose>
        <c:when test="${role == 'admin'}">
            <p style="color: red;">Администратор</p>
        </c:when>
        <c:when test="${role == 'user'}">
            <p style="color: blue;">Пользователь</p>
        </c:when>
        <c:otherwise>
            <p style="color: gray;">Гость</p>
        </c:otherwise>
    </c:choose>

    <!-- forEach -->
    <h3>Список пользователей:</h3>
    <c:set var="users" value="Анна,Борис,Виктор,Галина,Дмитрий"/>
    <ul>
        <c:forEach var="user" items="${users}" varStatus="status">
            <li>${status.index + 1}. ${user} (итерация: ${status.count})</li>
        </c:forEach>
    </ul>

    <!-- forTokens -->
    <h3>Разделение строки:</h3>
    <c:forTokens var="token" items="Java,JSP,Servlet,Spring" delims=",">
        <span style="background: lightblue; margin: 5px; padding: 3px;">${token}</span>
    </c:forTokens>

    

    <!-- url, param -->
    <c:url var="userProfileUrl" value="/user/profile">
        <c:param name="id" value="123"/>
        <c:param name="action" value="view"/>
    </c:url>
    <p>Ссылка на профиль: <a href="${userProfileUrl}">${userProfileUrl}</a></p>

    <!-- catch -->
    <c:catch var="exception">
        <%
            // Может вызвать исключение
            String test = null;
            test.length();
        %>
    </c:catch>
    <c:if test="${not empty exception}">
        <p style="color: red;">Ошибка перехвачена: ${exception.message}</p>
    </c:if>

    <!-- remove -->
    <c:remove var="username" scope="session"/>
    <p>После удаления: <c:out value="${username}" default="Переменная удалена"/></p>
</body>
</html>