<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>SSP12 - Jakarta EE 11 + JSTL 3.0</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .menu { background: #f5f5f5; padding: 20px; border-radius: 8px; }
        .menu a { display: block; padding: 10px; margin: 5px 0; background: #007bff; color: white; 
                 text-decoration: none; border-radius: 4px; }
        .menu a:hover { background: #0056b3; }
        .info { background: #e9ecef; padding: 15px; border-radius: 4px; margin: 20px 0; }
    </style>
</head>
<body>
    <h1>🚀 Проект SSP12 - Jakarta EE 11 + JSTL 3.0</h1>
    <p>Демонстрация JSTL 3.0 на Jakarta EE 11</p>
    
    <div class="info">
        <strong>Информация о сервере:</strong><br>
        Сервер: <%= application.getServerInfo() %><br>
        Servlet версия: <%= application.getMajorVersion() %>.<%= application.getMinorVersion() %><br>
        
    </div>

    <div class="menu">
        <h2>📋 Демонстрационные страницы:</h2>
        <a href="core_demo.jsp">🔹 Core теги (80%)</a>
        <a href="formatting_demo.jsp">🔸 Formatting теги (50%)</a>
        <a href="sql_demo.jsp">🔹 SQL теги (50%)</a>
        <a href="xml_demo.jsp">🔸 XML теги (50%)</a>
        <a href="functions_demo.jsp">🔹 Functions теги (50%)</a>
        <a href="custom_tags_demo.jsp">🎯 Пользовательские теги</a>
    </div>

    <h3>📚 Используемые технологии:</h3>
    <ul>
        <li>Jakarta EE 11</li>
        <li>JSTL 3.0</li>
        <li>Tomcat 11</li>
        <li>JSP 3.1</li>
        <li>Java 17+</li>
    </ul>
</body>
</html>