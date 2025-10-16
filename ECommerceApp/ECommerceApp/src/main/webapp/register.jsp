<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Register</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"> <!-- ✅ Responsive -->
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: #f4f4f9;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .register-container {
            background: #fff;
            padding: 30px 25px;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 420px;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #2c3e50;
        }

        .error {
            background: #ffdddd;
            border: 1px solid #e74c3c;
            color: #e74c3c;
            padding: 10px;
            margin-bottom: 15px;
            border-radius: 5px;
            text-align: center;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            color: #2c3e50;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"],
        input[type="tel"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 18px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 1rem;
        }

        button {
            width: 100%;
            padding: 12px;
            background: #1abc9c;
            color: #fff;
            border: none;
            border-radius: 5px;
            font-size: 1rem;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        button:hover {
            background: #16a085;
        }

        /* ✅ Responsive */
        @media (max-width: 480px) {
            .register-container {
                padding: 20px 15px;
            }

            h2 {
                font-size: 1.3rem;
            }

            input, button {
                font-size: 0.95rem;
                padding: 9px;
            }
        }
    </style>
</head>
<body>
    <div class="register-container">
        <h2>Register</h2>

        <c:if test="${not empty error}">
            <div class="error">${error}</div>
        </c:if>

        <form method="post" action="RegisterServlet">
            <label for="name">Name:</label>
            <input name="name" id="name" type="text" required />

            <label for="email">Email:</label>
            <input name="email" id="email" type="email" required />

            <label for="password">Password:</label>
            <input name="password" id="password" type="password" required />

            <label for="phone">Phone:</label>
            <input name="phone" id="phone" type="tel" />

            <button type="submit">Register</button>
        </form>
    </div>
</body>
</html>
