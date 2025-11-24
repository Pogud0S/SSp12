package com.example.tags;

import jakarta.servlet.jsp.JspException;
import jakarta.servlet.jsp.JspWriter;
import jakarta.servlet.jsp.tagext.SimpleTagSupport;
import java.io.IOException;

public class PrintTableTagHandler extends SimpleTagSupport {
    private String tableName;
    private String dataSource = "java:comp/env/jdbc/TestDB";
    private int maxRows = 100;
    private String cssClass = "isp-data-table";

    @Override
    public void doTag() throws JspException, IOException {
        JspWriter out = getJspContext().getOut();
        
        // Демо-режим: показываем заглушку вместо реальной таблицы
        StringBuilder html = new StringBuilder();
        
        html.append("<div style=\"border: 2px dashed #ccc; padding: 20px; background: #f9f9f9;\">");
        html.append("<h4>Демо таблицы: ").append(tableName).append("</h4>");
        html.append("<p><em>Реальная таблица будет отображена при настройке DataSource</em></p>");
        
        html.append("<table class=\"").append(cssClass).append("\" border=\"1\" style=\"border-collapse: collapse; width: 100%;\">");
        
        // Заголовок таблицы
        html.append("<thead><tr style=\"background-color: #f2f2f2;\">");
        html.append("<th style=\"padding: 8px; border: 1px solid #ddd;\">ID</th>");
        html.append("<th style=\"padding: 8px; border: 1px solid #ddd;\">Название</th>");
        html.append("<th style=\"padding: 8px; border: 1px solid #ddd;\">Описание</th>");
        html.append("</tr></thead>");
        
        // Тело таблицы (демо данные)
        html.append("<tbody>");
        html.append("<tr><td>1</td><td>Демо запись 1</td><td>Пример данных</td></tr>");
        html.append("<tr><td>2</td><td>Демо запись 2</td><td>Пример данных</td></tr>");
        html.append("<tr><td>3</td><td>Демо запись 3</td><td>Пример данных</td></tr>");
        html.append("</tbody>");
        
        html.append("</table>");
        
        html.append("<p style=\"font-size: 12px; color: #666;\">")
            .append("Демо-режим. Макс. строк: ").append(maxRows).append(", DataSource: ").append(dataSource)
            .append("</p>");
        html.append("</div>");
        
        out.println(html.toString());
    }

    // Getters and Setters
    public String getTableName() { return tableName; }
    public void setTableName(String tableName) { this.tableName = tableName; }
    public String getDataSource() { return dataSource; }
    public void setDataSource(String dataSource) { this.dataSource = dataSource; }
    public int getMaxRows() { return maxRows; }
    public void setMaxRows(int maxRows) { this.maxRows = maxRows; }
    public String getCssClass() { return cssClass; }
    public void setCssClass(String cssClass) { this.cssClass = cssClass; }
}