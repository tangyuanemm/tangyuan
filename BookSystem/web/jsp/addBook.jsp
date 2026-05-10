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
    <title>添加图书</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card">
                <div class="card-header bg-success text-white">
                    <h3 class="mb-0">📖 添加图书</h3>
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/BookServlet" method="post">
                        <input type="hidden" name="action" value="add">

                        <div class="mb-3">
                            <label class="form-label">书名 *</label>
                            <input type="text" name="name" class="form-control" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">作者</label>
                            <input type="text" name="author" class="form-control">
                        </div>

                        <div class="mb-3">
                            <label class="form-label">价格 *</label>
                            <input type="number" step="0.01" name="price" class="form-control" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">库存 *</label>
                            <input type="number" name="stock" class="form-control" required>
                        </div>

                        <button type="submit" class="btn btn-success">✅ 保存</button>
                        <a href="${pageContext.request.contextPath}/BookServlet?action=list" class="btn btn-secondary">取消</a>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>