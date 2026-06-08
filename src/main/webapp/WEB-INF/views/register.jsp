<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Create Account</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
        }

        body{
            font-family:'Inter',sans-serif;
            background:#f5f5f4;
            display:flex;
            justify-content:center;
            align-items:center;
            min-height:100vh;
            color:#111827;
        }

        .card{
            width:420px;
            background:white;
            border:1px solid #e7e5e4;
            border-radius:24px;
            padding:40px;
        }

        .logo{
            width:14px;
            height:14px;
            border-radius:50%;
            background:#111827;
            margin:auto;
            margin-bottom:16px;
        }

        h1{
            text-align:center;
            font-size:28px;
            margin-bottom:8px;
        }

        .subtitle{
            text-align:center;
            color:#71717a;
            margin-bottom:30px;
            font-size:14px;
        }

        .form-group{
            margin-bottom:16px;
        }

        label{
            display:block;
            margin-bottom:8px;
            font-size:14px;
            font-weight:500;
        }

        input{
            width:100%;
            padding:14px;
            border:1px solid #d6d3d1;
            border-radius:14px;
            font-family:'Inter',sans-serif;
            font-size:14px;
        }

        input:focus{
            outline:none;
            border-color:#111827;
        }

        button{
            width:100%;
            padding:14px;
            border:none;
            border-radius:14px;
            background:#111827;
            color:white;
            font-weight:600;
            cursor:pointer;
            margin-top:10px;
        }

        button:hover{
            opacity:.92;
        }

        .footer{
            text-align:center;
            margin-top:20px;
            color:#71717a;
            font-size:14px;
        }

        .footer a{
            color:#111827;
            text-decoration:none;
            font-weight:600;
        }

        .error{
            background:#fee2e2;
            color:#b91c1c;
            padding:12px;
            border-radius:12px;
            margin-bottom:18px;
            text-align:center;
            font-size:14px;
        }

        .success{
            background:#dcfce7;
            color:#15803d;
            padding:12px;
            border-radius:12px;
            margin-bottom:18px;
            text-align:center;
            font-size:14px;
        }
        .error-message{
            margin-top:15px;
            padding:12px;
            background:#fee2e2;
            color:#b91c1c;
            border-radius:12px;
            text-align:center;
            font-size:14px;
        }
    </style>
</head>
<body>

<div class="card">

    <div class="logo"></div>

    <h1>Create Account</h1>

    <p class="subtitle">
        Start tracking your expenses today
    </p>

    <% if(request.getAttribute("error") != null){ %>
    <div class="error">
        <%= request.getAttribute("error") %>
    </div>
    <% } %>


    <form method="post" action="/register">

        <div class="form-group">
            <label>Full Name</label>
            <input
                    type="text"
                    name="name"
                    placeholder="John Doe"
                    required>
        </div>

        <div class="form-group">
            <label>Email</label>
            <input
                    type="email"
                    name="email"
                    placeholder="john@example.com"
                    required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input
                    type="password"
                    name="password"
                    placeholder="Create a password"
                    required>
        </div>

        <button type="submit">
            Create Account
        </button>

    </form>

    <div class="footer">
        Already have an account?
        <a href="/login">Sign In</a>
    </div>

</div>

</body>
</html>