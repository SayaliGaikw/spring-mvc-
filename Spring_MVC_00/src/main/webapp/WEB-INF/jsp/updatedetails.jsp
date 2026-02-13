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
     <form action="update-account">
     <input type="text" name="id" value="${emp.id }" >
     <input type="text" name="name" value="${emp.name }" >
     <input type="text" name="sal" value="${emp.sal }">
     <input type="submit" value="Update Account">
     </form>
     <jsp:include page="footer.jsp"></jsp:include>
     
</body>
</html>