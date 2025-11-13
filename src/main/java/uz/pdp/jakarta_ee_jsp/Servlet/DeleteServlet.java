package uz.pdp.jakarta_ee_jsp.Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import uz.pdp.jakarta_ee_jsp.db.DB;

import java.io.IOException;
import java.util.UUID;

@WebServlet(name = "DeleteServlet", value = "/delete")
public class DeleteServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.sendRedirect("delete.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        if (idParam != null) {
            UUID id = UUID.fromString(idParam); // stringni UUID ga o‘tkazish
            DB.users.removeIf(user -> user.getId().equals(id)); // UUID bilan solishtirish
        }
        resp.sendRedirect("users.jsp"); // yoki users.jsp
    }
}
