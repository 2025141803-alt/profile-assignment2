<%@ page import="java.sql.*" %>
<%
    String url = "jdbc:derby://localhost:1527/student_profiles";
    String user = "app";
    String password = "app";

    Class.forName("org.apache.derby.jdbc.ClientDriver");
    Connection conn = DriverManager.getConnection(url, user, password);

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        PreparedStatement ps = conn.prepareStatement(
            "UPDATE PROFILE SET NAME=?, PROGRAM=?, EMAIL=?, HOBBIES=?, INTRO=? WHERE ID=?"
        );

        ps.setString(1, request.getParameter("name"));
        ps.setString(2, request.getParameter("program"));
        ps.setString(3, request.getParameter("email"));
        ps.setString(4, request.getParameter("hobbies"));
        ps.setString(5, request.getParameter("intro"));
        ps.setInt(6, Integer.parseInt(request.getParameter("id")));

        ps.executeUpdate();
        ps.close();
        conn.close();

        response.sendRedirect("viewProfiles.jsp");
        return;
    }

    int id = Integer.parseInt(request.getParameter("id"));
    PreparedStatement ps =
        conn.prepareStatement("SELECT * FROM PROFILE WHERE ID=?");
    ps.setInt(1, id);
    ResultSet rs = ps.executeQuery();
    rs.next();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Profile</title>
    <style>
        body {
            font-family: Arial;
            background: #FFF8C6;
            padding: 40px;
        }
        .card {
            max-width: 500px;
            margin: auto;
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 2px 8px #ddd;
        }
        h2 {
            text-align: center;
            color: #ff77aa;
        }
        label {
            font-weight: bold;
            display: block;
            margin-top: 12px;
        }
        input, textarea {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
            border-radius: 8px;
            border: 1px solid #ccc;
        }
        textarea {
            resize: vertical;
        }
        .btn-container {
            text-align: center;
            margin-top: 20px;
        }
        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 15px;
        }
        .save-btn {
            background: #6aa6ff;
            color: white;
        }
        .cancel-btn {
            background: #ccc;
            margin-left: 10px;
        }
    </style>
</head>

<body>

<div class="card">
    <h2>Edit Profile</h2>

    <form method="post">
        <input type="hidden" name="id" value="<%= id %>">

        <label>Full Name</label>
        <input type="text" name="name" value="<%= rs.getString("NAME") %>" required>

        <label>Program</label>
        <input type="text" name="program" value="<%= rs.getString("PROGRAM") %>">

        <label>Email</label>
        <input type="email" name="email" value="<%= rs.getString("EMAIL") %>">

        <label>Hobbies</label>
        <input type="text" name="hobbies" value="<%= rs.getString("HOBBIES") %>">

        <label>Introduction</label>
        <textarea name="intro"><%= rs.getString("INTRO") %></textarea>

        <div class="btn-container">
            <button type="submit" class="btn save-btn">Save Changes</button>
            <a href="viewProfiles.jsp">
                <button type="button" class="btn cancel-btn">Cancel</button>
            </a>
        </div>
    </form>
</div>

</body>
</html>

<%
    rs.close();
    ps.close();
    conn.close();
%>
