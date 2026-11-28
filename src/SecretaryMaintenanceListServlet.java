
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/SecretaryMaintenanceListServlet")
public class SecretaryMaintenanceListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            !"SECRETARY".equals(session.getAttribute("role"))) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        String sql =
            "SELECT m.maintenance_id, " +
            "mem.full_name, mem.flat_number, " +
            "m.billing_month, m.amount, " +
            "m.due_date, m.payment_status " +
            "FROM maintenance m " +
            "INNER JOIN members mem " +
            "ON m.member_id = mem.member_id " +
            "ORDER BY m.maintenance_id DESC";

        List<Map<String, String>> bills = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Map<String, String> bill = new HashMap<>();

                bill.put("maintenance_id",
                         rs.getString("maintenance_id"));

                bill.put("full_name",
                         rs.getString("full_name"));

                bill.put("flat_number",
                         rs.getString("flat_number"));

                bill.put("billing_month",
                         rs.getString("billing_month"));

                bill.put("amount",
                         rs.getString("amount"));

                bill.put("due_date",
                         rs.getString("due_date"));

                bill.put("payment_status",
                         rs.getString("payment_status"));

                bills.add(bill);
            }

            request.setAttribute("bills", bills);

            request.getRequestDispatcher(
                "/secretary/maintenance-list.jsp"
            ).forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                "Unable to load maintenance bills.", e
            );
        }
    }
}
