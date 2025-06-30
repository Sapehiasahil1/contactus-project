<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Something Went Wrong</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
        }

        .error-container {
            background-color: #ffffff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
            text-align: center;
            max-width: 500px;
        }

        .error-container h1 {
            font-size: 36px;
            color: #dc3545;
            margin-bottom: 20px;
        }

        .error-container p {
            font-size: 18px;
            color: #333333;
            margin-bottom: 30px;
        }

        .error-container a {
            display: inline-block;
            text-decoration: none;
            color: #ffffff;
            background-color: #007bff;
            padding: 12px 24px;
            border-radius: 6px;
            transition: background-color 0.3s ease;
        }

        .error-container a:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

<div class="error-container">
    <h1>Oops! An Error Occurred</h1>
    <p>We’re sorry, something went wrong while processing your request.<br>Please try again or contact support if the issue persists.</p>
    <a href="${pageContext.request.contextPath}/admin/login">Return</a>
</div>

</body>
</html>