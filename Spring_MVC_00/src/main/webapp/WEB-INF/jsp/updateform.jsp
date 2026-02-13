<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<form action ="update-salary ">
<jsp:include page="header.jsp"></jsp:include>
<input type="text" name="id" placeholder="Enter id  here">
<input type="text" name="sal" placeholder="Enter salary here">
<input type="submit" value="update salary">
</form>
<jsp:include page="footer.jsp"></jsp:include>

</body>
</html>