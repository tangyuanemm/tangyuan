<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>登录成功</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0;
        }
        .success-card {
            background: white;
            padding: 50px;
            border-radius: 15px;
            text-align: center;
            max-width: 400px;
        }
        .success-icon {
            width: 80px;
            height: 80px;
            background: #28a745;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 25px;
        }
        .success-icon span { color: white; font-size: 50px; }
        h2 { color: #333; margin-bottom: 10px; }
        .username { color: #667eea; font-weight: bold; font-size: 20px; }
        .btn {
            display: inline-block;
            padding: 12px 25px;
            background-color: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <div class="success-card">
        <div class="success-icon"><span>✓</span></div>
        <h2>登录成功！</h2>
        <p>欢迎回来，<span class="username">${sessionScope.user.username}</span>！</p>
        <a href="${pageContext.request.contextPath}/jsp/login.jsp" class="btn">返回登录页</a>
    </div>
</body>
</html>