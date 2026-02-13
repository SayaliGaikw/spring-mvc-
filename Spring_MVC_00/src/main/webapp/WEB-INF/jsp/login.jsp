<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
     <form action="login">
     <h3 style="color:red">${errormsg }</h3>
     <input type="text" name="name" placeholder="enter name here">
     <input type="text" name="password" placeholder="enter password here">
     <input type="submit" value="login">
     </form>

</body>
</html>