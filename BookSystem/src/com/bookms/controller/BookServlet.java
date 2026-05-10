package com.bookms.controller;

import com.bookms.model.Book;
import com.bookms.service.BookService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/BookServlet")
public class BookServlet extends HttpServlet {
    private BookService bookService = new BookService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        if (session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/jsp/login.jsp");
            return;
        }

        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "list":
                listBooks(req, resp);
                break;
            case "edit":
                showEditForm(req, resp);
                break;
            case "delete":
                deleteBook(req, resp);
                break;
            default:
                listBooks(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("add".equals(action)) {
            addBook(req, resp);
        } else if ("update".equals(action)) {
            updateBook(req, resp);
        }
    }

    private void listBooks(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("bookList", bookService.getAllBooks());
        req.getRequestDispatcher("/jsp/bookList.jsp").forward(req, resp);
    }

    private void addBook(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Book book = new Book();
        book.setName(req.getParameter("name"));
        book.setAuthor(req.getParameter("author"));
        book.setPrice(new BigDecimal(req.getParameter("price")));
        book.setStock(Integer.parseInt(req.getParameter("stock")));
        bookService.addBook(book);
        resp.sendRedirect(req.getContextPath() + "/BookServlet?action=list");
    }

    private void showEditForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        Book book = bookService.getBookById(id);
        req.setAttribute("book", book);
        req.getRequestDispatcher("/jsp/editBook.jsp").forward(req, resp);
    }

    private void updateBook(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Book book = new Book();
        book.setId(Integer.parseInt(req.getParameter("id")));
        book.setName(req.getParameter("name"));
        book.setAuthor(req.getParameter("author"));
        book.setPrice(new BigDecimal(req.getParameter("price")));
        book.setStock(Integer.parseInt(req.getParameter("stock")));
        bookService.updateBook(book);
        resp.sendRedirect(req.getContextPath() + "/BookServlet?action=list");
    }

    private void deleteBook(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        bookService.deleteBook(id);
        resp.sendRedirect(req.getContextPath() + "/BookServlet?action=list");
    }
}