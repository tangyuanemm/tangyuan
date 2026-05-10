<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.bookms.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>✨ 梦幻主菜单</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }
        .navbar {
            background: rgba(255,255,255,0.95);
            backdrop-filter: blur(10px);
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }
        .welcome-card {
            background: linear-gradient(135deg, #667eea, #764ba2);
            border-radius: 30px;
            padding: 40px;
            text-align: center;
            color: white;
            box-shadow: 0 20px 40px -15px rgba(0,0,0,0.3);
            margin-top: 80px;
            margin-bottom: 40px;
        }
        .menu-card {
            background: rgba(255,255,255,0.95);
            backdrop-filter: blur(10px);
            border-radius: 25px;
            padding: 40px 20px;
            text-align: center;
            transition: all 0.4s ease;
            cursor: pointer;
            border: 1px solid rgba(255,255,255,0.3);
            height: 100%;
        }
        .menu-card:hover {
            transform: translateY(-15px) scale(1.02);
            box-shadow: 0 30px 50px -20px rgba(0,0,0,0.4);
            background: white;
        }
        .menu-icon {
            font-size: 60px;
            margin-bottom: 20px;
            display: inline-block;
            animation: float 3s ease-in-out infinite;
        }
        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }
        .menu-title {
            font-size: 22px;
            font-weight: 700;
            margin-bottom: 10px;
            color: #333;
        }
        .menu-desc {
            font-size: 14px;
            color: #666;
            margin-bottom: 20px;
        }
        .btn-enter {
            background: linear-gradient(135deg, #667eea, #764ba2);
            border: none;
            border-radius: 40px;
            padding: 8px 30px;
            color: white;
            transition: all 0.3s ease;
        }
        .btn-enter:hover {
            transform: scale(1.05);
            box-shadow: 0 10px 20px -5px rgba(102,126,234,0.5);
        }
        .footer {
            text-align: center;
            padding: 30px;
            color: rgba(255,255,255,0.8);
            margin-top: 40px;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg fixed-top">
        <div class="container">
            <a class="navbar-brand fw-bold" style="font-size: 24px;">✨ 梦幻图书馆 ✨</a>
            <div class="ms-auto">
                <span class="me-3">👋 欢迎回来，<strong><%= user.getUsername() %></strong></span>
                <a href="${pageContext.request.contextPath}/LogoutServlet" class="btn btn-outline-danger btn-sm rounded-pill">🚪 退出登录</a>
            </div>
        </div>
    </nav>

    <div class="container">
        <div class="welcome-card">
            <h1 style="font-family: 'Playfair Display', serif;">📚 浩瀚书海，等你探索</h1>
            <p class="mt-2">今日宜读书，宜学习，宜成长 ✨</p>
        </div>

        <div class="row g-4">
            <div class="col-md-6 col-lg-4">
                <div class="menu-card">
                    <div class="menu-icon">📚</div>
                    <div class="menu-title">图书管理</div>
                    <div class="menu-desc">查看、添加、编辑、删除图书</div>
                    <a href="${pageContext.request.contextPath}/BookServlet?action=list" class="btn btn-enter">进入 →</a>
                </div>
            </div>

            <div class="col-md-6 col-lg-4">
                <div class="menu-card">
                    <div class="menu-icon">👥</div>
                    <div class="menu-title">用户中心</div>
                    <div class="menu-desc">个人信息管理</div>
                    <button class="btn btn-enter" onclick="alert('✨ 功能开发中，敬请期待 ✨')">即将开放</button>
                </div>
            </div>

            <div class="col-md-6 col-lg-4">
                <div class="menu-card">
                    <div class="menu-icon">📖</div>
                    <div class="menu-title">借阅记录</div>
                    <div class="menu-desc">我的借阅历史</div>
                    <button class="btn btn-enter" onclick="alert('✨ 功能开发中，敬请期待 ✨')">即将开放</button>
                </div>
            </div>
        </div>

        <div class="footer">
            <p>🌟 每一本书，都是一个新世界 🌟</p>
            <p class="small">梦幻图书管理系统 © 2026 | 让阅读更美好</p>
        </div>
    </div>
</body>
</html>