<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql"%>  

<html>
<head>
<meta charset="UTF-8">
<title>Employee Management</title>
<style>
    /* General Reset */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: Arial, sans-serif;
    }

    body {
        background-color: #f5f7fa;
        color: #333;
        padding: 20px;
    }

    h1 {
        text-align: center;
        margin-bottom: 20px;
        color: #1a1a1a;
    }

    /* Form container */
    .form-container {
        background-color: #ffffff;
        padding: 25px;
        margin: 20px auto;
        border-radius: 10px;
        max-width: 900px;
        box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-bottom: 20px;
    }

    th, td {
        padding: 12px 15px;
        text-align: left;
    }

    th {
        background-color: #007bff;
        color: #ffffff;
        font-weight: bold;
    }

    td {
        background-color: #e9f2ff;
        color: #333;
    }

    tr:hover td {
        background-color: #d0e4ff;
    }

    input[type="text"], input[type="number"], input[type="datetime-local"], select {
        width: 90%;
        padding: 8px 10px;
        margin: 5px 0;
        border-radius: 5px;
        border: 1px solid #ccc;
    }

    input[type="submit"] {
        background-color: #007bff;
        color: #fff;
        padding: 10px 20px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-weight: bold;
    }

    input[type="submit"]:hover {
        background-color: #0056b3;
    }

    .checkbox-label {
        display: flex;
        align-items: center;
        gap: 10px;
    }

    @media(max-width: 768px) {
        table, th, td {
            font-size: 14px;
        }

        input[type="text"], input[type="number"], input[type="datetime-local"], select {
            width: 100%;
        }
    }

</style>
</head>

<body>

<!-- INSERT FORM -->
<div class="form-container">
    <h1>Insert Employee Record</h1>
    <form action="InsertEmployees.jsp" method="POST">
        <table border="1">
            <tr>
                <th>Field</th>
                <th>Input</th>
            </tr>
            <tr><td>First Name</td><td><input type="text" name="firstName" required></td></tr>
            <tr><td>Last Name</td><td><input type="text" name="lastName" required></td></tr>
            <tr><td>Age</td><td><input type="number" name="age" min="18" max="100" required></td></tr>
            <tr><td>Phone Number</td><td><input type="text" name="Phonenumber" required></td></tr>
            <tr><td>Join Date</td><td><input type="datetime-local" name="joindate" required></td></tr>
            <tr><td colspan="2" style="text-align:center;"><input type="submit" value="Insert"></td></tr>
        </table>
    </form>
</div>

<!-- UPDATE FORM -->
<div class="form-container">
    <h1>Update Employee Record</h1>
    <sql:setDataSource var="myDB"
        driver="com.mysql.cj.jdbc.Driver"
        url="jdbc:mysql://localhost:3306/javaproject"
        user="root"
        password="pennarasi@1016"/>

    <sql:query dataSource="${myDB}" var="ids">
        SELECT id FROM projectcode
    </sql:query>

    <form action="Updatepage.jsp" method="POST">
        <table border="1">
            <tr>
                <td>Employee ID</td>
                <td>
                    <select name="myId" required>
                        <c:forEach var="myId" items="${ids.rows}">
                            <option value="${myId.id}">${myId.id}</option>
                        </c:forEach>
                    </select>
                </td>
            </tr>
            <tr>
                <td class="checkbox-label"><input type="checkbox" name="myField" value="firstName"> First Name</td>
                <td><input type="text" name="firstNameInput"></td>
            </tr>
            <tr>
                <td class="checkbox-label"><input type="checkbox" name="myField" value="lastName"> Last Name</td>
                <td><input type="text" name="lastNameInput"></td>
            </tr>
            <tr>
                <td class="checkbox-label"><input type="checkbox" name="myField" value="age"> Age</td>
                <td><input type="number" name="ageInput" min="18" max="100"></td>
            </tr>
            <tr>
                <td class="checkbox-label"><input type="checkbox" name="myField" value="Phonenumber"> Phone Number</td>
                <td><input type="text" name="phone_numberInput"></td>
            </tr>
            <tr>
                <td class="checkbox-label"><input type="checkbox" name="myField" value="joindate"> Join Date</td>
                <td><input type="datetime-local" name="joindateInput"></td>
            </tr>
            <tr><td colspan="2" style="text-align:center;"><input type="submit" value="Update"></td></tr>
        </table>
    </form>
</div>

<!-- DELETE FORM -->
<div class="form-container">
    <h1>Delete Employee Record</h1>
    <form action="Deletepage.jsp" method="POST">
        <table border="1">
            <tr>
                <td>Employee ID</td>
                <td>
                    <select name="myDeleteId" required>
                        <c:forEach var="myId" items="${ids.rows}">
                            <option value="${myId.id}">${myId.id}</option>
                        </c:forEach>
                    </select>
                </td>
            </tr>
            <tr><td colspan="2" style="text-align:center;"><input type="submit" value="Delete"></td></tr>
        </table>
    </form>
</div>

<!-- LIST EMPLOYEES -->
<div class="form-container">
    <h1>View All Employees</h1>
    <form action="ListEmployee.jsp" method="POST" style="text-align:center;">
        <input type="submit" value="Show Employees">
    </form>
</div>

</body>
</html>