package com.profile;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String studentId = request.getParameter("studentId");
        String program = request.getParameter("program");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String intro = request.getParameter("intro");

      
        String cleanName = "";
        if (name != null) {
            cleanName = name.replaceAll("\\s+", "").toLowerCase();
        }

        String website = "www." + cleanName + ".com";
        String github = "https://github.com/" + cleanName;
        String twitter = "https://twitter.com/" + cleanName;
        String instagram = "https://instagram.com/" + cleanName;
        String facebook = "https://facebook.com/" + cleanName;
  

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO PROFILE (name, student_id, program, email, hobbies, intro) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, studentId);
            ps.setString(3, program);
            ps.setString(4, email);
            ps.setString(5, hobbies);
            ps.setString(6, intro);

            ps.executeUpdate();

       
            request.setAttribute("name", name);

      
            if (name != null) {
                request.setAttribute("nameUpper", name.toUpperCase());
            } else {
                request.setAttribute("nameUpper", "");
            }
        

            request.setAttribute("studentId", studentId);
            request.setAttribute("program", program);
            request.setAttribute("email", email);
            request.setAttribute("hobbies", hobbies);
            request.setAttribute("intro", intro);

            request.setAttribute("website", website);
            request.setAttribute("github", github);
            request.setAttribute("twitter", twitter);
            request.setAttribute("instagram", instagram);
            request.setAttribute("facebook", facebook);
          

            request.getRequestDispatcher("profile.jsp").forward(request, response);

        } 
        catch (Exception e) {
            e.printStackTrace();

            response.setContentType("text/html");
            response.getWriter().println("<h2>Error occurred</h2>");
            response.getWriter().println("<pre>" + e.getMessage() + "</pre>");
        }
    }
}
