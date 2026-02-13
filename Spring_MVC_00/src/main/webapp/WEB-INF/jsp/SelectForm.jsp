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
<form action="select-user">
<input type="text" name="id" placeholder="Enter id here">
<input type="submit" value="get record">
</form>
<jsp:include page="footer.jsp"></jsp:include>

</body>
</html>