<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>EcommerceApp - Home</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"> <!-- Responsive -->
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: #f4f4f9;
        }

        header {
            background: #2c3e50;
            color: #fff;
            padding: 20px;
            text-align: center;
        }

        /* Navigation bar */
        nav {
            background: #34495e;
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
        }

        nav a {
            color: #fff;
            text-decoration: none;
            padding: 14px 20px;
            display: block;
        }

        nav a:hover {
            background: #1abc9c;
        }

        /* Section */
        section {
            padding: 40px 20px;
            text-align: center;
        }

        .btn {
            display: inline-block;
            padding: 12px 20px;
            margin: 10px;
            background: #1abc9c;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: background 0.3s ease;
        }

        .btn:hover {
            background: #16a085;
        }

        /* Footer */
        footer {
            margin-top: 20px;
            background: #2c3e50;
            color: #fff;
            text-align: center;
            padding: 15px;
        }

        /* ✅ Responsive Design */
        @media (max-width: 768px) {
            nav {
                flex-direction: column;
                align-items: center;
            }

            nav a {
                width: 100%;
                text-align: center;
                border-top: 1px solid #2c3e50;
            }

            section {
                padding: 20px 10px;
            }

            .btn {
                width: 90%;
                max-width: 300px;
            }
        }

        @media (max-width: 480px) {
            header h1 {
                font-size: 1.5rem;
            }

            nav a {
                padding: 12px;
                font-size: 0.9rem;
            }

            section h2 {
                font-size: 1.2rem;
            }

            section p {
                font-size: 0.9rem;
            }
        }
    </style>
</head>
<body>

<header>
    <h1>Welcome to EcommerceApp</h1>
</header>

<nav>
    <a href="index.jsp">Home</a>
    <a href="register.jsp">Register</a>
    <a href="login.jsp">Login</a>
    <a href="products">Products</a>
    <a href="cart">Cart</a>
    <a href="checkout">Checkout</a>
</nav>

<section>
    <h2>Your One-Stop Online Shop</h2>
    <p>Browse products, add them to your cart, and checkout securely!</p>
    <a href="products" class="btn">Start Shopping</a>
</section>

<footer>
    <p>&copy; 2025 EcommerceApp. All Rights Reserved.</p>
</footer>

</body>
</html>
