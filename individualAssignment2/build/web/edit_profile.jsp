<%@ page import="java.sql.*" %>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<html>
<head>
    <title>Personal Profile Form</title>
    <meta charset="UTF-8">
    <style>
       body {
        font-family: Arial, sans-serif;
        background: #f0faff;
        margin: 0;
        padding: 20px;
    }

    .container {
        width: 60%;
        margin: auto;
        background: white;
        padding: 35px;
        border-radius: 10px;
        box-shadow: 0px 6px 15px rgba(0,0,0,0.15);
    }

    h2 {
        text-align: center;
        margin-bottom: 30px;
        font-size: 36px;
        color: #008cff;
    }

    .required {
        color: red;
        font-weight: bold;
        font-size: 18px;
    }

    .row {
        display: flex;
        gap: 25px;
        margin-bottom: 20px;
    }

    .field {
        flex: 1;
        display: flex;
        flex-direction: column;
    }

    label {
        font-size: 20px;
        font-weight: bold;
        margin-bottom: 8px;
    }

    input, textarea {
        padding: 15px;
        font-size: 18px;
        margin-top: 5px;
        border: 1px solid #ccc;
        border-radius: 8px;
    }

    textarea {
        font-size: 18px;
    }

    button {
        width: 100%;
        padding: 16px;
        margin-top: 25px;
        background: #008cff;
        border: none;
        color: white;
        font-size: 22px;
        border-radius: 8px;
        cursor: pointer;
        transition: background 0.3s;
    }

    button:hover {
        background: #006fd1;
    }

    @media (max-width: 700px) {
        .row {
            flex-direction: column;
        }
    }
    </style>
</head>
<body>

<div class="container">
    <h2>Personal Profile Information</h2>
    <h3>Update</h3>
    
    <%
        String pID = request.getParameter("pID");
        if (pID != null && !pID.isEmpty()) {
            try {
                Connection conn = DriverManager.getConnection(
                    "jdbc:derby://localhost:1527/student_profiles","app","app"
                );

                String sql = "SELECT * FROM profile WHERE pID = ?";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setString(1, pID);
                ResultSet rs = ps.executeQuery();

                if(rs.next()) {
                    String name = rs.getString("name");
                    String studentId = rs.getString("studentId");
                    String program = rs.getString("programme");
                    String email = rs.getString("email");
                    String hobbies = rs.getString("hobby");
                    String intro = rs.getString("introduction");
    %>

    <form action="UpdateProfileServlet" method="post">
        <input type="hidden" name="pID" value="<%= pID %>">
        
        <div class="row">
        <div class="field">
            <label>Name:<span class="required">*</span></label>
            <input type="text" name="name" value="<%= name %>" required>
        </div>
        <div class="field">
            <label>Student ID:<span class="required">*</span></label>
            <input type="text" name="studentId" value="<%= studentId %>" required>
        </div>
    </div>

    <div class="row">
        <div class="field">
            <label>Program:<span class="required">*</span></label>
            <input type="text" name="program" value="<%= program %>" required>
        </div>
        <div class="field">
            <label>Email:<span class="required">*</span></label>
            <input type="email" name="email" value="<%= email %>" required>
        </div>
    </div>

    <div class="row">
        <div class="field">
            <label>Hobbies:</label>
            <input type="text" name="hobbies" value="<%= hobbies %>">
        </div>
    </div>

    <div class="row">
        <div class="field">
            <label>Short Self-Introduction:</label>
            <textarea name="intro" rows="4"><%= intro %></textarea>
        </div>
    </div>

        <button type="submit">Update Profile</button><br>
        <a href="viewProfile.jsp" style="display:inline-block; margin-top:20px; padding:10px 20px; background:green; color:white; text-decoration:none; border-radius:5px;">
           Back
        </a>
    </form>
    <%
                } else {
                    out.println("<p>Profile not found.</p>");
                }
                rs.close();
                ps.close();
                conn.close();
            } catch(Exception e) {
                out.println("<p>Error: " + e.getMessage() + "</p>");
            }
        } else {
            out.println("<p>Invalid profile ID.</p>");
        }
    %>
</div>

</body>
</html>