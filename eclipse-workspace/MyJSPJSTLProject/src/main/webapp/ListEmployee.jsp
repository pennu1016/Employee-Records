<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="sl314.myclasses.Data" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee List</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f6f8;
        color: #333;
        padding: 20px;
    }

    h1 {
        text-align: center;
        margin-bottom: 30px;
        color: #1a1a1a;
    }

    /* Table styling */
    table {
        width: 100%;
        border-collapse: collapse;
        margin: auto;
        background-color: #ffffff;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        border-radius: 8px;
        overflow: hidden;
    }

    th, td {
        padding: 12px 15px;
        text-align: center;
        border-bottom: 1px solid #ddd;
    }

    th {
        background-color: #007bff;
        color: #fff;
        font-weight: bold;
        text-transform: uppercase;
    }

    tr:nth-child(even) td {
        background-color: #f2f9ff;
    }

    tr:hover td {
        background-color: #d0e7ff;
        transition: 0.3s;
    }

    /* Back button */
    #back {
        display: block;
        width: 200px;
        margin: 30px auto;
        padding: 10px 0;
        text-align: center;
        background-color: #007bff;
        color: white;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        text-decoration: none;
        font-weight: bold;
    }

    #back:hover {
        background-color: #0056b3;
    }

    @media(max-width: 768px) {
        th, td {
            font-size: 14px;
            padding: 8px 10px;
        }
    }
</style>
</head>
<body>

<h1>Employee List</h1>

<%  
Data d = (Data)application.getAttribute("data");
ResultSet rs = d.reload();
%>

<table>
    <thead>
        <tr>
            <th>ID</th>
            <th>First Name</th>
            <th>Last Name</th>
            <th>Age</th>
            <th>Phone</th>
            <th>Join Date</th>
        </tr>
    </thead>
    <tbody>
    <%
        while(rs.next()) {
    %>
        <tr>
            <td><%=rs.getInt(1)%></td>
            <td><%=rs.getString(2)%></td>
            <td><%=rs.getString(3)%></td>
            <td><%=rs.getInt(4)%></td>
            <td><%=rs.getString(5)%></td>
            <td><%=rs.getDate(6)%></td>
        </tr>
    <%
        }
    %>
    </tbody>
</table>

<div id="back"><button onclick="history.back();">Go back</button></div>

</body>
</html>