<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*,java.util.*,java.text.*" isELIgnored="false"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%String fName=request.getParameter("firstName");
String lName=request.getParameter("lastName");
String ageStr=request.getParameter("age");

int age=Integer.parseInt(ageStr);
String Pnumber=request.getParameter("Phonenumber");

String jDateStr=request.getParameter("joindate");

java.sql.Date jDate=null;

try
{
	SimpleDateFormat s=new SimpleDateFormat("yyyy-MM-dd'T'hh:mm");
	jDate=new java.sql.Date(s.parse(jDateStr).getTime());
	
}
catch(ParseException pe)
{
	pe.printStackTrace();
}




%>

<sql:setDataSource var="myDB" driver="com.mysql.cj.jdbc.Driver"
         url="jdbc:mysql://localhost:3306/javaproject"
         user="root"  password="pennarasi@1016"/>
         
 <sql:update dataSource="${myDB}" var="count">
 
 insert into projectcode(firstName,lastName,age,Phonenumber,joindate) values (?,?,?,?,?)
 
 <sql:param value="<%=fName%>"></sql:param>
 <sql:param value="<%=lName%>"></sql:param>
 <sql:param value="<%=age%>"></sql:param>
  <sql:param value="<%=Pnumber%>"></sql:param>
 <sql:param value="<%=jDate%>"></sql:param>
 
 
 
 </sql:update>
 
 <H1>${count} number of records inserted successfully</H1>
 

</body>
</html>