<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Profiles</title>
    <style>
        body {
            font-family: Arial;
            background: #FFF8C6;
            padding: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }
        th, td {
            border: 1px solid #ccc;
            padding: 10px;
        }
        th {
            background: #ffb6c1;
        }
        .action-btn {
            padding: 5px 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        .edit-btn { background: #6aa6ff; color: white; }
        .delete-btn { background: #ff6b6b; color: white; }
        .search-box {
            margin-bottom: 20px;
        }
        .top-bar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 20px;
}
.search-box input {
    padding: 6px 10px;
    border-radius: 8px;
    border: 1px solid #ccc;
}
.search-box button {
    padding: 6px 15px;
    border-radius: 8px;
    border: none;
    background: #6aa6ff;
    color: white;
    cursor: pointer;
}
.search-box {
    margin-bottom: 20px;
    text-align: right;   
}

    </style>
</head>
<body>
<div class="top-bar">
    <a href="index.html">
        <button class="action-btn edit-btn">Back</button>
    </a>
</div>

<h2>All Student Profiles</h2>

<!-- SEARCH BAR -->
<form method="get" class="search-box">
    <input type="text" name="keyword" placeholder="Search by column">
    <button type="submit">Search</button>
</form>

<table>
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Student ID</th>
    <th>Program</th>
    <th>Email</th>
    <th>Hobbies</th>
    <th>Intro</th>
    <th>Actions</th>
</tr>

<%
    String keyword = request.getParameter("keyword");

    String url = "jdbc:derby://localhost:1527/student_profiles";
    String user = "app";
    String password = "app";

    Class.forName("org.apache.derby.jdbc.ClientDriver");
    Connection conn = DriverManager.getConnection(url, user, password);

   String sql = "SELECT * FROM PROFILE";
if (keyword != null && !keyword.trim().isEmpty()) {
    sql += " WHERE NAME LIKE ? "
         + "OR STUDENT_ID LIKE ? "
         + "OR PROGRAM LIKE ? "
         + "OR EMAIL LIKE ? "
         + "OR HOBBIES LIKE ? "
         + "OR INTRO LIKE ?";
}

PreparedStatement ps = conn.prepareStatement(sql);

if (keyword != null && !keyword.trim().isEmpty()) {
    for (int i = 1; i <= 6; i++) {
        ps.setString(i, "%" + keyword + "%");
    }
}



    ResultSet rs = ps.executeQuery();

    while (rs.next()) {
%>
<tr>
    <td><%= rs.getInt("ID") %></td>
    <td><%= rs.getString("NAME") %></td>
    <td><%= rs.getString("STUDENT_ID") %></td>
    <td><%= rs.getString("PROGRAM") %></td>
    <td><%= rs.getString("EMAIL") %></td>
    <td><%= rs.getString("HOBBIES") %></td>
    <td><%= rs.getString("INTRO") %></td>
    <td>
        <a href="editProfile.jsp?id=<%= rs.getInt("ID") %>">
            <button class="action-btn edit-btn">Edit</button>
        </a>
        <a href="deleteProfile.jsp?id=<%= rs.getInt("ID") %>"
           onclick="return confirm('Are you sure you want to delete this profile?');">
            <button class="action-btn delete-btn">Delete</button>
        </a>
    </td>
</tr>
<%
    }

    rs.close();
    ps.close();
    conn.close();
%>

</table>

</body>
</html>
