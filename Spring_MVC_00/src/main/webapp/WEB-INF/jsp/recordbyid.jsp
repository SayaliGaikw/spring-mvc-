<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, 
        initial-scale=1, shrink-to-fit=no">
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" 
          href=
"https://stackpath.bootstrapcdn.com/bootstrap/4.2.1/css/bootstrap.min.css"
          integrity=
"sha384-GJzZqFGwb1QTTN6wy59ffF1BuGJpLSa9DkKMp0DgiMDm4iYMj70gZWKYbI706tWS" 
        crossorigin="anonymous">
    <title>Bootstrap Tables</title>
    <style>
        h1 {
            color: green;
            text-align: center;
        }

        div {
            margin-top: 10px;
        }
    </style>
</head>

<body>
<jsp:include page="header.jsp"></jsp:include>
    <div class="container">
        <table class="table">
            <thead>
                <tr>
                    <th scope="col">Employee Id</th>
                    <th scope="col">Employee Name</th>
                    <th scope="col">Employee Salary</th>
                </tr>
            </thead>
            <jsp:include page="footer.jsp"></jsp:include>
            
            <tbody>
                <tr>
                    <td>${emp.id }</td>
                    <td>${emp.name }</td>
                    <td>${emp.sal}</td>
                </tr>
            </tbody>
        </table>
    </div>
</body>

</html>