<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>✨ 梦幻图书管理系统 ✨</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Poppins', sans-serif;
            min-height: 100vh;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            position: relative;
            overflow-x: hidden;
        }
        /* 漂浮动画背景 */
        .bubble {
            position: fixed;
            background: rgba(255,255,255,0.1);
            border-radius: 50%;
            pointer-events: none;
            animation: float 8s infinite ease-in-out;
            z-index: 0;
        }
        @keyframes float {
            0%, 100% { transform: translateY(0) rotate(0deg); }
            50% { transform: translateY(-20px) rotate(180deg); }
        }
        /* 主卡片 */
        .glass-card {
            background: rgba(255,255,255,0.95);
            backdrop-filter: blur(10px);
            border-radius: 30px;
            box-shadow: 0 25px 50px -12px rgba(0,0,0,0.5), 0 0 0 1px rgba(255,255,255,0.2);
            overflow: hidden;
            transition: transform 0.3s ease;
            position: relative;
            z-index: 10;
        }
        .glass-card:hover {
            transform: translateY(-5px);
        }
        /* 渐变头部 */
        .gradient-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 30px;
            text-align: center;
            position: relative;
        }
        .gradient-header h3 {
            font-family: 'Playfair Display', serif;
            font-size: 32px;
            margin: 0;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.2);
        }
        .gradient-header p {
            margin: 5px 0 0;
            opacity: 0.9;
        }
        /* 装饰光效 */
        .glow {
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.3) 0%, transparent 70%);
            animation: rotate 10s linear infinite;
        }
        @keyframes rotate {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }
        /* 输入框样式 */
        .fancy-input {
            border-radius: 15px !important;
            border: 2px solid #e0e0e0 !important;
            padding: 12px 20px !important;
            transition: all 0.3s ease;
        }
        .fancy-input:focus {
            border-color: #667eea !important;
            box-shadow: 0 0 20px rgba(102,126,234,0.3) !important;
            transform: scale(1.02);
        }
        /* 炫酷按钮 */
        .fancy-btn {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            border-radius: 40px;
            padding: 12px;
            font-weight: 600;
            letter-spacing: 1px;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }
        .fancy-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px -5px rgba(102,126,234,0.5);
        }
        .fancy-btn:active {
            transform: translateY(0);
        }
        /* 链接样式 */
        .fancy-link {
            color: #764ba2;
            text-decoration: none;
            transition: all 0.3s ease;
            display: inline-block;
        }
        .fancy-link:hover {
            color: #667eea;
            transform: translateX(3px);
            text-shadow: 0 0 5px rgba(102,126,234,0.5);
        }
        /* 分割线 */
        .divider {
            display: flex;
            align-items: center;
            text-align: center;
            color: #999;
            font-size: 12px;
        }
        .divider::before,
        .divider::after {
            content: '';
            flex: 1;
            border-bottom: 1px solid #e0e0e0;
        }
        .divider span {
            margin: 0 10px;
        }
    </style>
</head>
<body>
    <!-- 漂浮气泡 -->
    <div id="bubbles"></div>

    <div class="container mt-5 pt-5">
        <div class="row justify-content-center">
            <div class="col-md-5">
                <div class="glass-card">
                    <div class="gradient-header">
                        <div class="glow"></div>
                        <h3>📖 梦幻图书管理系统</h3>
                        <p>✨ 开启你的阅读之旅 ✨</p>
                    </div>
                    <div class="card-body p-4">
                        <% if (request.getAttribute("error") != null) { %>
                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                <strong>❌ 错误！</strong> <%= request.getAttribute("error") %>
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        <% } %>
                        <% if (request.getParameter("msg") != null) { %>
                            <div class="alert alert-success alert-dismissible fade show" role="alert">
                                <strong>✅ 成功！</strong> <%= request.getParameter("msg") %>
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        <% } %>

                        <form action="${pageContext.request.contextPath}/LoginServlet" method="post">
                            <div class="mb-3">
                                <label class="form-label">👤 用户名</label>
                                <input type="text" name="username" class="form-control fancy-input" placeholder="输入用户名" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">🔒 密码</label>
                                <input type="password" name="password" class="form-control fancy-input" placeholder="输入密码" required>
                            </div>
                            <button type="submit" class="btn btn-primary w-100 fancy-btn">🚀 登录系统</button>
                        </form>

                        <div class="divider my-4">
                            <span>✨</span>
                        </div>

                        <div class="text-center">
                            <a href="${pageContext.request.contextPath}/jsp/register.jsp" class="fancy-link me-3">📝 还没有账号？立即注册</a>
                            <span class="text-muted">|</span>
                            <a href="${pageContext.request.contextPath}/jsp/forgotPassword.jsp" class="fancy-link ms-3">🔑 忘记密码？</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // 生成漂浮气泡
        function createBubbles() {
            const bubblesContainer = document.getElementById('bubbles');
            for (let i = 0; i < 30; i++) {
                const bubble = document.createElement('div');
                bubble.className = 'bubble';
                const size = Math.random() * 80 + 20;
                bubble.style.width = size + 'px';
                bubble.style.height = size + 'px';
                bubble.style.left = Math.random() * 100 + '%';
                bubble.style.top = Math.random() * 100 + '%';
                bubble.style.animationDelay = Math.random() * 5 + 's';
                bubble.style.animationDuration = Math.random() * 6 + 5 + 's';
                bubble.style.opacity = Math.random() * 0.3;
                bubblesContainer.appendChild(bubble);
            }
        }
        createBubbles();
    </script>
</body>
</html>