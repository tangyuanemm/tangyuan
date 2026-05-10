<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.bookms.model.Book" %>
<%@ page import="com.bookms.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Book> bookList = (List<Book>) request.getAttribute("bookList");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>📚 梦幻书库</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
        }
        .book-card {
            background: white;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
            overflow: hidden;
            transition: all 0.3s ease;
        }
        .book-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 25px 45px rgba(0,0,0,0.15);
        }
        .book-header {
            background: linear-gradient(135deg, #667eea, #764ba2);
            padding: 20px;
            color: white;
        }
        .table-custom {
            border-radius: 15px;
            overflow: hidden;
        }
        .table-custom th {
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            padding: 15px;
            border: none;
        }
        .table-custom td {
            padding: 12px 15px;
            vertical-align: middle;
        }
        .table-custom tr:hover {
            background: rgba(102,126,234,0.05);
        }
        .btn-custom {
            border-radius: 40px;
            padding: 6px 20px;
            transition: all 0.3s ease;
        }
        .btn-custom:hover {
            transform: scale(1.05);
        }
    </style>
</head>
<body>
<div class="container mt-4">
    <div class="book-card">
        <div class="book-header">
            <h3 class="mb-0">📚 梦幻书库</h3>
            <p class="mb-0 small">探索知识的海洋</p>
        </div>
        <div class="p-4">
            <div class="mb-4">
                <a href="${pageContext.request.contextPath}/jsp/main.jsp" class="btn btn-secondary btn-custom">← 返回主菜单</a>
                <a href="${pageContext.request.contextPath}/jsp/addBook.jsp" class="btn btn-success btn-custom float-end">+ 添加新书</a>
            </div>

            <div class="table-responsive">
                <table class="table table-custom">
                    <thead>
                        <tr>
                            <th>📖 ID</th>
                            <th>📕 书名</th>
                            <th>✍️ 作者</th>
                            <th>💰 价格</th>
                            <th>📊 库存</th>
                            <th>⚙️ 操作</th>
                        </tr>
                    </thead>
                    <tbody>
                    <% if (bookList != null && !bookList.isEmpty()) {
                        for (Book book : bookList) { %>
                        <tr>
                            <td><strong>#<%= book.getId() %></strong></td>
                            <td><%= book.getName() %></td>
                            <td><%= book.getAuthor() %></td>
                            <td style="color: #e74c3c; font-weight: bold;">¥<%= book.getPrice() %></td>
                            <td><span class="badge bg-info"><%= book.getStock() %> 本</span></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/BookServlet?action=edit&id=<%= book.getId() %>" class="btn btn-primary btn-sm btn-custom">✏️ 编辑</a>
                                <a href="${pageContext.request.contextPath}/BookServlet?action=delete&id=<%= book.getId() %>" class="btn btn-danger btn-sm btn-custom" onclick="return confirm('确定要删除《<%= book.getName() %>》吗？')">🗑️ 删除</a>
                            </td>
                        </tr>
                    <% }
                    } else { %>
                        <tr>
                            <td colspan="6" class="text-center py-5">
                                <div style="font-size: 50px;">📭</div>
                                <p class="mt-2">书库空空如也，快去添加第一本书吧~</p>
                            </td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
</body>
</html>