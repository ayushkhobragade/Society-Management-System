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

@WebServlet("/SocietyInformationServlet")
public class SocietyInformationServlet extends HttpServlet {

    private boolean isSecretary(HttpServletRequest request) {
        HttpSession session = request.getSession(false);

        return session != null
                && session.getAttribute("userId") != null
                && "SECRETARY".equals(session.getAttribute("role"));
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        if (!isSecretary(request)) {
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
                    "/secretary/society-information.jsp"
            ).forward(request, response);

        } catch (Exception e) {
            throw new ServletException("Unable to load society information.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        if (!isSecretary(request)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String societyName = request.getParameter("societyName");
        String societyAddress = request.getParameter("societyAddress");
        String totalFlatsText = request.getParameter("totalFlats");
        String secretaryName = request.getParameter("secretaryName");
        String contactNumber = request.getParameter("contactNumber");
        String email = request.getParameter("email");
        String aboutSociety = request.getParameter("aboutSociety");

        societyName = societyName == null ? "" : societyName.trim();
        societyAddress = societyAddress == null ? "" : societyAddress.trim();
        secretaryName = secretaryName == null ? "" : secretaryName.trim();
        contactNumber = contactNumber == null ? "" : contactNumber.trim();
        email = email == null ? "" : email.trim();
        aboutSociety = aboutSociety == null ? "" : aboutSociety.trim();

        int totalFlats;

        try {
            totalFlats = Integer.parseInt(totalFlatsText);
        } catch (Exception e) {
            request.setAttribute("error", "Please enter a valid total flats number.");
            request.getRequestDispatcher(
                    "/secretary/society-information.jsp"
            ).forward(request, response);
            return;
        }

        if (societyName.isEmpty()
                || societyAddress.isEmpty()
                || secretaryName.isEmpty()
                || totalFlats <= 0) {

            request.setAttribute("error", "Please fill all required fields correctly.");
            request.getRequestDispatcher(
                    "/secretary/society-information.jsp"
            ).forward(request, response);
            return;
        }

        String sql = """
            INSERT INTO society_information
            (id, society_name, society_address, total_flats,
             secretary_name, contact_number, email, about_society)
            VALUES (1, ?, ?, ?, ?, ?, ?, ?)
            ON DUPLICATE KEY UPDATE
                society_name = VALUES(society_name),
                society_address = VALUES(society_address),
                total_flats = VALUES(total_flats),
                secretary_name = VALUES(secretary_name),
                contact_number = VALUES(contact_number),
                email = VALUES(email),
                about_society = VALUES(about_society)
            """;

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, societyName);
            ps.setString(2, societyAddress);
            ps.setInt(3, totalFlats);
            ps.setString(4, secretaryName);
            ps.setString(5, contactNumber);
            ps.setString(6, email);
            ps.setString(7, aboutSociety);

            ps.executeUpdate();

            response.sendRedirect(
                    request.getContextPath()
                    + "/SocietyInformationServlet?success=1"
            );

        } catch (Exception e) {
            throw new ServletException("Unable to save society information.", e);
        }
    }
}