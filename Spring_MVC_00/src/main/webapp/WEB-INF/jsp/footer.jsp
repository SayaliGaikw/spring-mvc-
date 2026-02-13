<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Footer</title>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family: 'Poppins', sans-serif;
}

.footer{
    width:100%;
    background:brown;
    color:white;
    text-align:center;
    padding:20px 10px;
    position:fixed;
    bottom:0;
    left:0;
    box-shadow: 0 -4px 10px rgba(0,0,0,0.2);
}

.footer h1{
    font-size:18px;
    font-weight:600;
    letter-spacing:1px;
}

.footer p{
    font-size:12px;
    margin-top:5px;
    opacity:0.9;
}

/* Responsive */
@media(max-width:600px){
    .footer h1{
        font-size:15px;
    }
}
</style>
</head>

<body>

<div class="footer">
    <h1>Riyality Software Services</h1>
    <p>© 2026 All Rights Reserved</p>
</div>

</body>
</html>
