
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Society Management - Login</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            background:
                linear-gradient(
                    rgba(12, 29, 49, 0.48),
                    rgba(12, 29, 49, 0.48)
                ),
                url('images/society-bg.webp');

            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .login-container {
            width: 100%;
            max-width: 410px;
            background: #ffffff;
            padding: 40px;
            border-radius: 12px;
            border: 1px solid #e5eaf1;
            box-shadow: 0 12px 35px rgba(0, 0, 0, 0.25);
        }

        .login-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .login-icon {
            width: 62px;
            height: 62px;
            background: #e5f0ff;
            color: #173b67;
            border-radius: 12px;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 23px;
            font-weight: 700;
            letter-spacing: 1px;
            margin: 0 auto 18px;
        }

        .login-header h1 {
            color: #173b67;
            font-size: 23px;
            margin-bottom: 8px;
        }

        .login-header p {
            color: #718096;
            font-size: 14px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            color: #263445;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .form-group input {
            width: 100%;
            padding: 13px;
            border: 1px solid #d9e1eb;
            border-radius: 7px;
            outline: none;
            font-size: 14px;
            background: #ffffff;
        }

        .form-group input:focus {
            border-color: #2876c7;
            box-shadow: 0 0 0 3px rgba(40, 118, 199, 0.10);
        }

        .login-button {
            width: 100%;
            padding: 13px;
            background: #173b67;
            color: white;
            border: none;
            border-radius: 7px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        .login-button:hover {
            background: #2876c7;
        }

        .login-footer {
            text-align: center;
            margin-top: 25px;
            color: #8793a2;
            font-size: 12px;
        }

        @media (max-width: 480px) {
            .login-container {
                padding: 30px 23px;
            }

            .login-header h1 {
                font-size: 21px;
            }
        }
    </style>
</head>

<body>

    <div class="login-container">

        <div class="login-header">

            <div class="login-icon">SM</div>

            <h1>Society Management</h1>

            <p>Welcome! Please login to continue.</p>

        </div>

        <form action="LoginServlet" method="post">

            <div class="form-group">
                <label for="username">Username</label>

                <input
                    type="text"
                    id="username"
                    name="username"
                    placeholder="Enter your username"
                    required
                >
            </div>

            <div class="form-group">
                <label for="password">Password</label>

                <input
                    type="password"
                    id="password"
                    name="password"
                    placeholder="Enter your password"
                    required
                >
            </div>

            <button type="submit" class="login-button">
                Login
            </button>

        </form>

        <div class="login-footer">
            Society Management System
        </div>

    </div>

</body>
</html>
