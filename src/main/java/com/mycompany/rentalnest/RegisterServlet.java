package com.mycompany.rentalnest;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")   // 👈 lowercase, simple URL
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO;

    public void init() {
        userDAO = new UserDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String confirm = request.getParameter("confirm");

        if (!password.equals(confirm)) {
            out.println("<h3 style='color:red;'>Passwords do not match!</h3>");
            request.getRequestDispatcher("register.html").include(request, response);
            return;
        }

        User newUser = new User(name, email, phone, password);

        boolean success = userDAO.insertUser(newUser);

        if (success) {
            out.println("<h3 style='color:green;'>Registration Successful! <a href='login.html'>Login here</a></h3>");
        } else {
            out.println("<h3 style='color:red;'>Registration Failed. Try again.</h3>");
            request.getRequestDispatcher("register.html").include(request, response);
        }
    }
}
