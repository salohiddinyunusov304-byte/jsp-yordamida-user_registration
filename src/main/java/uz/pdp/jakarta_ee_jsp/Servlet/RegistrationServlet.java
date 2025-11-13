package uz.pdp.jakarta_ee_jsp.Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import uz.pdp.jakarta_ee_jsp.db.DB;
import uz.pdp.jakarta_ee_jsp.entity.User;

import java.io.IOException;
import java.util.Date;
import java.util.UUID;

@WebServlet(name = "RegistrationServlet", value = "/registr")
public class RegistrationServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.sendRedirect("registr.jsp");
    }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String firstname = req.getParameter("firstname");
        String lastname = req.getParameter("lastname");
        String username = req.getParameter("username");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String repassword = req.getParameter("repassword");

        User user = User.builder()
                .id(UUID.randomUUID())
                .createdAt(new Date())
                .firstName(firstname)
                .lastName(lastname)
                .username(username)
                .email(email)
                .password(password)
                .build();
        DB.users.add(user);

        resp.sendRedirect("login.jsp");
    }
}
