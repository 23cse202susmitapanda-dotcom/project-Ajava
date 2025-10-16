<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Checkout</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"> <!-- ✅ Responsive -->
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background: #f4f4f9;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        form {
            max-width: 600px;
            margin: auto;
            background: #fff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
        }

        input[type="text"],
        textarea,
        select {
            width: 100%;
            padding: 10px;
            margin-bottom: 18px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 1rem;
        }

        textarea {
            resize: vertical;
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

        .back-link {
            display: block;
            text-align: center;
            margin-top: 15px;
            text-decoration: none;
            color: #2c3e50;
            font-weight: bold;
        }

        .back-link:hover {
            color: #1abc9c;
        }

        /* ✅ Responsive adjustments */
        @media (max-width: 768px) {
            body {
                padding: 10px;
            }

            form {
                padding: 20px;
            }

            button {
                font-size: 0.95rem;
            }
        }

        @media (max-width: 480px) {
            h2 {
                font-size: 1.3rem;
            }

            label {
                font-size: 0.9rem;
            }

            input, textarea, select {
                font-size: 0.9rem;
                padding: 8px;
            }

            button {
                padding: 10px;
                font-size: 0.9rem;
            }
        }
    </style>
</head>
<body>
    <h2>Checkout Page</h2>

    <form action="CheckoutServlet" method="post">
        <label for="fullname">Full Name:</label>
        <input type="text" name="fullname" id="fullname" required>

        <label for="address">Shipping Address:</label>
        <textarea name="address" id="address" rows="4" required></textarea>

        <label for="payment">Payment Method:</label>
        <select name="payment" id="payment">
            <option value="card">Credit/Debit Card</option>
            <option value="cod">Cash on Delivery</option>
        </select>

        <button type="submit">Place Order</button>
    </form>

    <a href="cart" class="back-link">⬅ Back to Cart</a>
</body>
</html>
