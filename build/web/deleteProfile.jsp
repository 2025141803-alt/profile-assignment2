<%@ page import="java.sql.*" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));

    String url = "jdbc:derby://localhost:1527/student_profiles";
    String user = "app";
    String password = "app";

    Class.forName("org.apache.derby.jdbc.ClientDriver");
    Connection conn = DriverManager.getConnection(url, user, password);

    PreparedStatement ps =
        conn.prepareStatement("DELETE FROM PROFILE WHERE ID = ?");
    ps.setInt(1, id);
    ps.executeUpdate();

    ps.close();
    conn.close();

    response.sendRedirect("viewProfiles.jsp");
%>
