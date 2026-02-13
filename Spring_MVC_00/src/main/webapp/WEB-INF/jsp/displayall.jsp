<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
    <head>
        <link
            href=
"https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css"
            rel="stylesheet"
        />
    </head>

    <body class="m-3">
    <jsp:include page="header.jsp"></jsp:include>
        <table class="table caption-top">
            <thead class="table-dark">
                <tr>
                    <th scope="col">Employee Id</th>
                    <th scope="col">Employee Name</th>
                    <th scope="col">Employee Salary</th>
                    <th scope="col">Update Employee Details</th>
                </tr>
            </thead>
            <tbody>
            <c:forEach items="${emplist}"  var="emp">
                <tr>
                    <td >${emp.id}</td>
                    <td>${emp.name}</td>
                    <td>${emp.sal}</td>
                  <td>  <a href="update-account-form?id= ${emp.id }">edit</a><td>
                </tr>
                </c:forEach>
        </table>
         <jsp:include page="footer.jsp"></jsp:include>
    </body>
   
    
</html>