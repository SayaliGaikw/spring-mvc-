<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<jsp:include page="header.jsp"></jsp:include>
<form action="add-user">
<input type="text" name="id" placeholder="enter id here">
<input type="text" name="name" placeholder="enter name here">
<input type="text" name="sal" placeholder="enter salary here">
<input type="submit" value="create account">
</form>
<jsp:include page="footer.jsp"></jsp:include>

</body>
</html>