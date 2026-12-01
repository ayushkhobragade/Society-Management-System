import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/MemberSocietyInformationServlet")
public class MemberSocietyInformationServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null
                || session.getAttribute("userId") == null
                || !"MEMBER".equals(session.getAttribute("role"))) {

            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String sql = "SELECT * FROM society_information WHERE id = 1";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                request.setAttribute("societyName", rs.getString("society_name"));
                request.setAttribute("societyAddress", rs.getString("society_address"));
                request.setAttribute("totalFlats", rs.getInt("total_flats"));
                request.setAttribute("secretaryName", rs.getString("secretary_name"));
                request.setAttribute("contactNumber", rs.getString("contact_number"));
                request.setAttribute("email", rs.getString("email"));
                request.setAttribute("aboutSociety", rs.getString("about_society"));
            }

            request.getRequestDispatcher(
                    "/member/society-information.jsp"
            ).forward(request, response);

        } catch (Exception e) {
            throw new ServletException("Unable to load society information.", e);
        }
    }
}