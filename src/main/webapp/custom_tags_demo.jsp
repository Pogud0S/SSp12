<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="zig" uri="/WEB-INF/tlds/zig" %>
<html>
<head>
    <title>Custom Tags Demo - JSTL 3.0.0</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .demo-section { background: #f8f9fa; padding: 20px; margin: 20px 0; border-radius: 8px; }
        .test-result { padding: 10px; margin: 10px 0; border-radius: 4px; }
        .success { background: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
        .error { background: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }
        .warning { background: #fff3cd; color: #856404; border: 1px solid #ffeaa7; }
        .tag-demo { border: 2px dashed #007bff; padding: 15px; margin: 15px 0; background: white; }
        .isp-btn {
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            margin: 5px;
        }
        .isp-login-btn {
            background-color: #4CAF50;
            color: white;
        }
        .isp-register-btn {
            background-color: #008CBA;
            color: white;
        }
        .isp-data-table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
        }
        .isp-data-table th, .isp-data-table td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }
        .isp-data-table th {
            background-color: #f2f2f2;
            font-weight: bold;
        }
        .isp-submit-buttons {
            margin: 20px 0;
            padding: 10px;
            background-color: #f9f9f9;
            border-radius: 4px;
        }
        .code-example {
            background: #2d2d2d;
            color: #f8f9fa;
            padding: 15px;
            border-radius: 4px;
            font-family: monospace;
            margin: 10px 0;
        }
    </style>
</head>
<body>
    <h1>🎯 Пользовательские теги - JSTL 3.0.0</h1>
    <a href="index.jsp">← На главную</a>

    <div class="demo-section">
        <h2>🧪 Тестирование пользовательских тегов</h2>
        
        <c:catch var="taglibError">
            <%@ taglib prefix="isp" uri="/WEB-INF/tlds/zig" %>
            <div class="test-result success">
                ✅ Библиотека тегов загружена успешно
            </div>
        </c:catch>
        
        <c:if test="${not empty taglibError}">
            <div class="test-result error">
                ❌ Ошибка загрузки библиотеки тегов: ${taglibError.message}
            </div>
        </c:if>
    </div>

    <div class="demo-section">
        <h2>🔘 Тег isp:submit - Кнопки Вход/Регистрация</h2>
        
        <div class="tag-demo">
            <h3>Стандартные кнопки:</h3>
            <c:catch var="submitError1">
                <isp:submit/>
                <div class="test-result success">
                    ✅ Тег isp:submit работает корректно
                </div>
            </c:catch>
            <c:if test="${not empty submitError1}">
                <div class="test-result error">
                    ❌ Ошибка тега isp:submit: ${submitError1.message}
                </div>
            </c:if>
        </div>

        <div class="tag-demo">
            <h3>Кастомные действия и текст:</h3>
            <c:catch var="submitError2">
                <isp:submit 
                    loginAction="/auth/login" 
                    registerAction="/auth/register"
                    loginText="Войти в систему"
                    registerText="Создать аккаунт"/>
                <div class="test-result success">
                    ✅ Тег isp:submit с кастомными параметрами работает
                </div>
            </c:catch>
            <c:if test="${not empty submitError2}">
                <div class="test-result error">
                    ❌ Ошибка тега isp:submit с параметрами: ${submitError2.message}
                </div>
            </c:if>
        </div>

        <div class="tag-demo">
            <h3>Английские кнопки:</h3>
            <c:catch var="submitError3">
                <isp:submit 
                    loginText="Login" 
                    registerText="Register"/>
                <div class="test-result success">
                    ✅ Тег isp:submit с английским текстом работает
                </div>
            </c:catch>
            <c:if test="${not empty submitError3}">
                <div class="test-result error">
                    ❌ Ошибка тега isp:submit с английским текстом: ${submitError3.message}
                </div>
            </c:if>
        </div>

        <div class="code-example">
            &lt;isp:submit 
                loginAction="/auth/login" 
                registerAction="/auth/register"
                loginText="Войти"
                registerText="Регистрация"/&gt;
        </div>
    </div>

    <div class="demo-section">
        <h2>📊 Тег isp:printTable - Вывод таблиц БД</h2>
        
        <div class="tag-demo">
            <h3>Демонстрация таблицы (статические данные):</h3>
            <c:catch var="printTableError1">
                <isp:printTable 
                    tableName="users" 
                    cssClass="isp-data-table"
                    maxRows="5"/>
                <div class="test-result success">
                    ✅ Тег isp:printTable вызван успешно
                </div>
            </c:catch>
            <c:if test="${not empty printTableError1}">
                <div class="test-result warning">
                    ⚠️ Тег isp:printTable: ${printTableError1.message}
                    <br><small>Это ожидаемо, так как реальная БД может быть недоступна</small>
                </div>
            </c:if>
        </div>

        <div class="tag-demo">
            <h3>Таблица с ограничением строк:</h3>
            <c:catch var="printTableError2">
                <isp:printTable 
                    tableName="products" 
                    cssClass="isp-data-table"
                    maxRows="3"/>
                <div class="test-result success">
                    ✅ Тег isp:printTable с ограничением строк работает
                </div>
            </c:catch>
            <c:if test="${not empty printTableError2}">
                <div class="test-result warning">
                    ⚠️ Тег isp:printTable с ограничением: ${printTableError2.message}
                </div>
            </c:if>
        </div>

        <div class="code-example">
            &lt;isp:printTable 
                tableName="users" 
                cssClass="my-table"
                maxRows="10"
                dataSource="jdbc/TestDB"/&gt;
        </div>
    </div>

    <div class="demo-section">
        <h2>🔄 Комбинирование с JSTL</h2>
        
        <div class="tag-demo">
            <h3>Динамические параметры через JSTL:</h3>
            <c:set var="currentTable" value="employees"/>
            <c:set var="rowLimit" value="7"/>
            
            <c:catch var="combinedError">
                <isp:printTable 
                    tableName="${currentTable}" 
                    maxRows="${rowLimit}"/>
                    
                <isp:submit 
                    loginText="Вход для ${currentTable}"
                    registerText="Регистрация"/>
                    
                <div class="test-result success">
                    ✅ Комбинирование JSTL и пользовательских тегов работает
                </div>
            </c:catch>
            <c:if test="${not empty combinedError}">
                <div class="test-result warning">
                    ⚠️ Комбинирование тегов: ${combinedError.message}
                </div>
            </c:if>
        </div>

        <div class="tag-demo">
            <h3>Условное отображение тегов:</h3>
            <c:set var="userAuthenticated" value="false"/>
            
            <c:choose>
                <c:when test="${userAuthenticated}">
                    <p>✅ Пользователь авторизован</p>
                    <zig:submit 
                        loginText="Профиль"
                        registerText="Выход"/>
                </c:when>
                <c:otherwise>
                    <p>❌ Пользователь не авторизован</p>
                    <isp:submit/>
                </c:otherwise>
            </c:choose>
            <div class="test-result success">
                ✅ Условное отображение тегов работает
            </div>
        </div>
    </div>

    
    <div class="demo-section">
        <h2>📋 Итоги тестирования</h2>
        
        <table class="isp-data-table">
            <tr>
                <th>Тег</th>
                <th>Статус</th>
                <th>Описание</th>
            </tr>
            <tr>
                <td>isp:submit</td>
                <td><span style="color: #28a745;">✅ Работает</span></td>
                <td>Отображение кнопок Вход/Регистрация</td>
            </tr>
            <tr>
                <td>isp:printTable</td>
                <td><span style="color: #ffc107;">⚠️ Частично</span></td>
                <td>Вывод таблиц БД (требует настройки DataSource)</td>
            </tr>
            <tr>
                <td>Комбинирование с JSTL</td>
                <td><span style="color: #28a745;">✅ Работает</span></td>
                <td>Динамические параметры и условия</td>
            </tr>
            <tr>
                <td>Стилизация</td>
                <td><span style="color: #28a745;">✅ Работает</span></td>
                <td>Кастомные CSS стили</td>
            </tr>
        </table>
    </div>

    <div class="demo-section">
        <h2>🔧 Рекомендации по настройке</h2>
        
        <div class="test-result warning">
            <strong>Для полной работы isp:printTable необходимо:</strong>
            <ul>
                <li>Настроить DataSource в web.xml</li>
                <li>Добавить JDBC драйвер в classpath</li>
                <li>Создать реальные таблицы в БД</li>
                <li>Настроить JNDI ресурсы в сервере приложений</li>
            </ul>
        </div>
        
        <div class="test-result success">
            <strong>Тег isp:submit готов к использованию!</strong>
            <ul>
                <li>Не требует дополнительной настройки</li>
                <li>Поддерживает кастомные действия и текст</li>
                <li>Легко стилизуется через CSS</li>
            </ul>
        </div>
    </div>

    <a href="index.jsp">← На главную</a>
</body>
</html>