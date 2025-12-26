<%@ page import="java.sql.*" %>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
    body {
        font-family: Arial, sans-serif;
        background: #f0faff;
        margin: 0;
        padding: 20px;
    }
    h2 {
        text-align: center;
        margin-bottom: 30px;
        font-size: 36px;
        color: #008cff;
    }
    .add-btn {
        display: inline-block;
        margin-bottom: 20px;
        padding: 12px 20px;
        background: #008cff;
        color: white;
        text-decoration: none;
        border-radius: 6px;
        font-size: 18px;
        transition: background 0.3s;
    }

    .add-btn:hover {
        background: #006fd1;
    }
    table {
        width: 100%;
        border-collapse: collapse;
        font-size: 16px;
    }
    
    .table-container {
        width: 100%;
        overflow-x: auto;
    }

    table thead {
        background: #008cff;
        color: white;
    }
    

    .container {
        width: 90%;
        max-width: 1200px;
        margin: auto;
        background: white;
        padding: 35px;
        border-radius: 10px;
        box-shadow: 0px 6px 15px rgba(0,0,0,0.15);
    }

    .top-bar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 20px;
    }

    .search-box {
        margin: 0;
    }

    .search-box input {
        padding: 10px 14px;
        font-size: 16px;
        width: 280px;
        border: 1px solid #ccc;
        border-radius: 6px;
    }

    

    th, td {
        padding: 14px;
        text-align: left;
        border-bottom: 1px solid #ddd;
        word-wrap: break-word;
        white-space: normal;
    }

    th {
        font-size: 18px;
    }

    .action-icons a {
        margin-right: 12px;
        color: #555;
        font-size: 18px;
        text-decoration: none;
        transition: color 0.3s;
    }

    .action-icons a:hover {
        color: #008cff;
    }

    @media (max-width: 768px) {
        table {
            font-size: 14px;
        }
        th, td {
            padding: 8px;
            font-size: 14px;
        }
    }
</style>

<%
    String msg = (String) session.getAttribute("msg");
    if (msg != null) {
%>
<script>
    alert("<%= msg %>");
</script>
<%
        session.removeAttribute("msg");
    }
%>

<html>
<head>
    <title>Student Profiles</title>
</head>
<body>

    <div class="container">
        <h2>Student Profiles</h2>

        <div class="top-bar">
        <a href="add_student.html" class="add-btn">
            <i class="fas fa-user-plus"></i> Add Student
        </a>

        <div class="search-box">
            <input type="text" id="searchInput" placeholder="Search student Id or Name..." onkeyup="filterTable()">
        </div>
    </div>
    <div class="table-container">
        <table>
            <thead>
                <tr>
                    <th>No</th>
                    <th>Student ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Programme</th>
                    <th>Hobby</th>
                    <th>Introduction</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>
            <%
                Connection conn = DriverManager.getConnection(
                    "jdbc:derby://localhost:1527/student_profiles","app","app");
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT * FROM profile");

                int count = 1;
                while (rs.next()) {
            %>
                <tr>
                    <td><%= count %></td>
                    <td><%= rs.getString("studentId") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getString("email") %></td>
                    <td><%= rs.getString("programme") %></td>
                    <td><%= rs.getString("hobby") %></td>
                    <td><%= rs.getString("introduction") %></td>
                    <td class="action-icons">
                        <a href="edit_profile.jsp?pID=<%= rs.getString("pID") %>" title="Edit">
                            <i class="fas fa-edit"></i>
                        </a>
                        <a href="DeleteProfileServlet?pID=<%= rs.getString("pID") %>"
                           onclick="return confirmDelete('<%= rs.getString("name") %>');"
                           title="Delete">
                            <i class="fas fa-trash"></i>
                        </a>
                    </td>
                </tr>
            <%
                count++;
                }
                conn.close();
            %>
            </tbody>
        </table>
    </div>
</div>

<script>
function filterTable() {
    let input = document.getElementById("searchInput").value.toLowerCase();
    let rows = document.querySelectorAll("tbody tr");

    rows.forEach(row => {
        let studentId = row.cells[1].textContent.toLowerCase();
        let name = row.cells[2].textContent.toLowerCase();     
        if (studentId.includes(input) || name.includes(input)) {
            row.style.display = "";
        } else {
            row.style.display = "none";
        }
    });
}      
    
function confirmDelete(profileName) {
    return confirm("Are you sure you want to delete this profile: " + profileName + "?");
}
</script>

</body>
</html>
