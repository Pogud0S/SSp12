package com.example.tags;

import jakarta.servlet.jsp.JspException;
import jakarta.servlet.jsp.JspWriter;
import jakarta.servlet.jsp.tagext.SimpleTagSupport;
import java.io.IOException;

public class SubmitTagHandler extends SimpleTagSupport {
    private String loginAction = "login.jsp";
    private String registerAction = "register.jsp";
    private String loginText = "Вход";
    private String registerText = "Регистрация";

    @Override
    public void doTag() throws JspException, IOException {
        JspWriter out = getJspContext().getOut();
        
        StringBuilder html = new StringBuilder();
        html.append("<div class=\"isp-submit-buttons\">");
        html.append("<form action=\"").append(loginAction).append("\" method=\"post\" style=\"display: inline;\">");
        html.append("<input type=\"submit\" value=\"").append(loginText).append("\" class=\"isp-btn isp-login-btn\"/>");
        html.append("</form>");
        html.append("&nbsp;");
        html.append("<form action=\"").append(registerAction).append("\" method=\"post\" style=\"display: inline;\">");
        html.append("<input type=\"submit\" value=\"").append(registerText).append("\" class=\"isp-btn isp-register-btn\"/>");
        html.append("</form>");
        html.append("</div>");
        
        out.println(html.toString());
    }

    // Getters and Setters
    public String getLoginAction() { return loginAction; }
    public void setLoginAction(String loginAction) { this.loginAction = loginAction; }
    public String getRegisterAction() { return registerAction; }
    public void setRegisterAction(String registerAction) { this.registerAction = registerAction; }
    public String getLoginText() { return loginText; }
    public void setLoginText(String loginText) { this.loginText = loginText; }
    public String getRegisterText() { return registerText; }
    public void setRegisterText(String registerText) { this.registerText = registerText; }
}