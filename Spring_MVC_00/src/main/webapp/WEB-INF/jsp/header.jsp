<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Header</title>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins', sans-serif;
}

body{
    background:white;
}

/* Header */
.header{
    width:100%;
    background:brown;
    padding:10px 40px;
    display:flex;
    align-items:center;
    justify-content:space-between;
    box-shadow:0 4px 10px rgba(0,0,0,0.2);
}

/* Navigation */
.nav{
    display:flex;
    gap:20px;
}

.nav a{
    color:white;
    text-decoration:none;
    padding:8px 16px;
    border-radius:25px;
    font-size:14px;
    transition:0.3s ease;
    background:rgba(255,255,255,0.15);
}

.nav a:hover{
    background:white;
    color:black;
    transform:translateY(-2px);
    box-shadow:0 4px 8px rgba(0,0,0,0.2);
}

/* Avatar Wrapper */
.avatar-wrapper{
    position:relative;
    display:flex;
    align-items:center;
    gap:10px;
    cursor:pointer;
}

.avatar{
    width:45px;
    height:45px;
    border-radius:50%;
    border:2px solid white;
    object-fit:cover;
    transition:0.3s ease;
}

.avatar:hover{
    transform:scale(1.1);
    box-shadow:0 0 10px rgba(255,255,255,0.8);
}

/* Username */
.username{
    color:white;
    font-weight:600;
}

/* Dropdown Menu */
.dropdown-menu{
    position:absolute;
    top:60px;
    right:0;
    display:none;
    z-index:100;
}

/* Circular Logout Button */
.dropdown-menu a{
    display:rectangle;
    width:60px;
    height:60px;
    line-height:60px;
    border-radius:50%;
    background:brown;
    color:white;
    text-align:center;
    font-weight:600;
    text-decoration:none;
    transition:0.3s ease;
    box-shadow:0 4px 10px rgba(0,0,0,0.3);
}

.dropdown-menu a:hover{
    background:white;
    color:brown;
    box-shadow:0 6px 12px rgba(0,0,0,0.4);
}

/* Responsive */
@media(max-width:600px){
    .header{
        flex-direction:column;
        gap:10px;
    }
    .nav{
        flex-wrap:wrap;
        justify-content:center;
    }
}
</style>
</head>

<body>

<div class="header">

    <!-- Navigation on Left -->
    <div class="nav">
        <a href="${pageContext.request.contextPath}/register-form">Register</a>
        <a href="${pageContext.request.contextPath}/update-user">Update Salary</a>
        <a href="${pageContext.request.contextPath}/select-record">Get Record</a>
        <a href="${pageContext.request.contextPath}/select-all">All Records</a>
    </div>

    <!-- Avatar on Right -->
    <div class="avatar-wrapper" onclick="toggleMenu()">
        <img src="https://img.freepik.com/premium-vector/default-female-user-profile-icon-vector-illustration_276184-169.jpg?w=360" 
             alt="user" class="avatar">
        <span class="username">${sessionScope.user}</span>

        <!-- Dropdown -->
        <div class="dropdown-menu" id="dropdownMenu">
            <a href="logout">Logout</a>
        </div>
        
    </div>

</div>

<script>
function toggleMenu() {
    const menu = document.getElementById("dropdownMenu");
    menu.style.display = (menu.style.display === "block") ? "none" : "block";
}

// Close dropdown when clicking outside
window.onclick = function(event) {
    if (!event.target.closest('.avatar-wrapper')) {
        const menu = document.getElementById("dropdownMenu");
        if(menu){
            menu.style.display = "none";
        }
    }
}
</script>

</body>
</html>