<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sql" uri="jakarta.tags.sql" %>
<html>
<head>
    <title>JSTL SQL Demo</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        table { border-collapse: collapse; width: 100%; margin: 20px 0; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; }
        .success { color: #28a745; }
        .error { color: #dc3545; }
        .demo-section { background: #f8f9fa; padding: 20px; margin: 20px 0; border-radius: 8px; }
    </style>
</head>
<body>
    <h2>JSTL SQL Теги (50%)</h2>
    <a href="index.jsp">← На главную</a>

    <div class="demo-section">
        <c:catch var="initError">
            <!-- setDataSource -->
            <sql:setDataSource var="dataSource"
                driver="org.h2.Driver"
                url="jdbc:h2:mem:testdb;DB_CLOSE_DELAY=-1"
                user="sa"
                password=""/>

            <!-- update - создание таблицы -->
            <sql:update dataSource="${dataSource}" var="createTable">
                CREATE TABLE IF NOT EXISTS users (
                    id INT PRIMARY KEY,
                    name VARCHAR(50),
                    email VARCHAR(50),
                    age INT
                )
            </sql:update>
            <p class="success">✅ Таблица users создана/проверена</p>

            <!-- Очистка таблицы перед вставкой -->
            <sql:update dataSource="${dataSource}">
                DELETE FROM users
            </sql:update>

            <!-- update - вставка данных -->
            <sql:update dataSource="${dataSource}" var="insertCount">
                INSERT INTO users (id, name, email, age) VALUES 
                (1, 'Иван Иванов', 'ivan@mail.ru', 25),
                (2, 'Петр Петров', 'petr@mail.ru', 30),
                (3, 'Мария Сидорова', 'maria@mail.ru', 28)
            </sql:update>
            <p class="success">✅ Добавлено записей: ${insertCount}</p>

        </c:catch>
        <c:if test="${not empty initError}">
            <p class="error">❌ Ошибка инициализации: ${initError.message}</p>
        </c:if>
    </div>

    <div class="demo-section">
        <c:catch var="queryError">
            <!-- query -->
            <sql:query dataSource="${dataSource}" var="result">
                SELECT * FROM users WHERE age > ?
                <sql:param value="26"/>
            </sql:query>

            <h3>Пользователи старше 26 лет:</h3>
            <table>
                <tr>
                    <th>ID</th>
                    <th>Имя</th>
                    <th>Email</th>
                    <th>Возраст</th>
                </tr>
                <c:forEach var="row" items="${result.rows}">
                    <tr>
                        <td>${row.id}</td>
                        <td>${row.name}</td>
                        <td>${row.email}</td>
                        <td>${row.age}</td>
                    </tr>
                </c:forEach>
            </table>
            <p>Найдено записей: ${result.rowCount}</p>
        </c:catch>
        <c:if test="${not empty queryError}">
            <p class="error">❌ Ошибка запроса: ${queryError.message}</p>
        </c:if>
    </div>

    <div class="demo-section">
        <c:catch var="transactionError">
            <!-- transaction -->
            <sql:transaction dataSource="${dataSource}">
                <sql:update var="updateCount">
                    UPDATE users SET age = age + 1 WHERE id = 1
                </sql:update>
                <sql:update var="deleteCount">
                    DELETE FROM users WHERE id = 3
                </sql:update>
            </sql:transaction>
            <p class="success">✅ Транзакция выполнена: обновлено ${updateCount}, удалено ${deleteCount}</p>
        </c:catch>
        <c:if test="${not empty transactionError}">
            <p class="error">❌ Ошибка транзакции: ${transactionError.message}</p>
        </c:if>
    </div>

    <div class="demo-section">
        <c:catch var="finalQueryError">
            <!-- param, dateParam -->
            <sql:query dataSource="${dataSource}" var="finalResult">
                SELECT * FROM users
            </sql:query>

            <h3>Финальный список пользователей:</h3>
            <table>
                <tr>
                    <c:forEach var="columnName" items="${finalResult.columnNames}">
                        <th>${columnName}</th>
                    </c:forEach>
                </tr>
                <c:forEach var="row" items="${finalResult.rows}">
                    <tr>
                        <td>${row.id}</td>
                        <td>${row.name}</td>
                        <td>${row.email}</td>
                        <td>${row.age}</td>
                    </tr>
                </c:forEach>
            </table>
            <p>Всего записей: ${finalResult.rowCount}</p>
        </c:catch>
        <c:if test="${not empty finalQueryError}">
            <p class="error">❌ Ошибка финального запроса: ${finalQueryError.message}</p>
        </c:if>
    </div>

    <a href="index.jsp">← На главную</a>
</body>
</html>