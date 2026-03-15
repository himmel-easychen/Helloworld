<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>New User Registration</title>
    <script>
        // 表单验证逻辑（和作业要求一致）
        function validateForm() {
            // 1. 验证用户名非空
            let username = document.forms["registerForm"]["username"].value;
            if (username === "") {
                alert("Username is required!");
                return false;
            }

            // 2. 验证密码非空且≥8位
            let password = document.forms["registerForm"]["password"].value;
            if (password === "") {
                alert("Password is required!");
                return false;
            }
            if (password.length < 8) {
                alert("Password must be at least 8 characters!");
                return false;
            }

            // 3. 验证邮箱格式
            let email = document.forms["registerForm"]["email"].value;
            let emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (email === "") {
                alert("Email is required!");
                return false;
            }
            if (!emailRegex.test(email)) {
                alert("Please enter a valid email!");
                return false;
            }

            // 4. 验证生日格式（yyyy-mm-dd）
            let birthdate = document.forms["registerForm"]["birthdate"].value;
            let dateRegex = /^\d{4}-\d{2}-\d{2}$/;
            if (birthdate === "") {
                alert("Birthdate is required!");
                return false;
            }
            if (!dateRegex.test(birthdate)) {
                alert("Birthdate must be in yyyy-mm-dd format!");
                return false;
            }

            return true;
        }
    </script>
    <!-- 简单样式，和作业截图一致 -->
    <style>
        .container { max-width: 400px; margin: 50px auto; }
        input { margin: 5px 0; padding: 8px; width: 100%; box-sizing: border-box; }
        .gender { margin: 10px 0; }
        input[type="submit"] {
            background-color: orange;
            color: white;
            border: none;
            cursor: pointer;
            font-size: 16px;
        }
        h3 { color: #333; text-align: center; }
    </style>
</head>
<body>
<div class="container">
    <h3>New User Registration!</h3>
    <!-- 表单提交方式为POST，对应Task2 -->
    <form name="registerForm" onsubmit="return validateForm()" method="post">
        <input type="text" name="username" placeholder="Username"><br>
        <input type="password" name="password" placeholder="password"><br>
        <input type="email" name="email" placeholder="Email"><br>
        <div class="gender">
            <input type="radio" name="gender" value="male" checked> Male
            <input type="radio" name="gender" value="female"> Female
        </div>
        <input type="text" name="birthdate" placeholder="Date of Birth (yyyy-mm-dd)"><br>
        <input type="submit" value="Register">
    </form>
</div>
</body>
</html>