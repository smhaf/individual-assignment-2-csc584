import student.bean.ProfileBean;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class ProfileServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        
        String studentId = request.getParameter("studentId");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String programme = request.getParameter("program");
        String hobby = request.getParameter("hobbies");
        String introduction = request.getParameter("intro");
//        System.out.println(studentId+name); // debug purpose
        
        ProfileBean profile = new ProfileBean();
        profile.setStudentId(studentId);
        profile.setName(name);
        profile.setEmail(email);
        profile.setProgramme(programme);
        profile.setHobby(hobby);
        profile.setIntroduction(introduction);
        try{
            Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/student_profiles","app","app");
            String query = "INSERT INTO profile (studentId, name, email, programme, hobby, introduction) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(query);
            stmt.setString(1, studentId);
            stmt.setString(2, name);
            stmt.setString(3, email);
            stmt.setString(4, programme);
            stmt.setString(5, hobby);
            stmt.setString(6, introduction);
            stmt.executeUpdate();
            conn.close();
            
            request.setAttribute("profile", profile);
            request.getRequestDispatcher("profile.jsp").forward(request, response);

        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
