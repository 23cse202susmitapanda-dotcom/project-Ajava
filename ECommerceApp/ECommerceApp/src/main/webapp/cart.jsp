<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Shopping Cart</title>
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

        /* Table container for responsiveness */
        .table-container {
            overflow-x: auto;
            background: #fff;
            padding: 15px;
            border-radius: 8px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 400px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
        }

        th {
            background: #2c3e50;
            color: white;
        }

        tr:nth-child(even) {
            background: #f9f9f9;
        }

        /* Buttons */
        button, a.btn {
            display: inline-block;
            padding: 12px 18px;
            margin-top: 15px;
            background: #1abc9c;
            color: #fff;
            text-decoration: none;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        button:hover, a.btn:hover {
            background: #16a085;
        }

        .actions {
            text-align: center;
            margin-top: 20px;
        }

        h3 {
            text-align: right;
            margin-top: 20px;
        }

        /* ✅ Responsive: Stack buttons & reduce padding on small screens */
        @media (max-width: 768px) {
            body {
                padding: 10px;
            }

            h2 {
                font-size: 1.5rem;
            }

            h3 {
                text-align: center;
                font-size: 1.2rem;
            }

            .actions {
                display: flex;
                flex-direction: column;
                gap: 10px;
            }

            button, a.btn {
                width: 100%;
            }
        }

        @media (max-width: 480px) {
            th, td {
                padding: 8px;
                font-size: 0.9rem;
            }

            h2 {
                font-size: 1.2rem;
            }
        }
    </style>
</head>
<body>
    <h2>Your Shopping Cart</h2>

    <div class="table-container">
        <table>
            <tr>
                <th>Product</th>
                <th>Qty</th>
                <th>Price</th>
                <th>Total</th>
            </tr>
            <!-- Example cart item -->
            <tr>
                <td>Laptop</td>
                <td>1</td>
                <td>₹50000</td>
                <td>₹50000</td>
            </tr>
            <tr>
                <td>Headphones</td>
                <td>2</td>
                <td>₹1500</td>
                <td>₹3000</td>
            </tr>
        </table>
    </div>

    <h3>Grand Total: ₹53000</h3>

    <div class="actions">
        <form action="CheckoutServlet" method="get">
            <button type="submit">Proceed to Checkout</button>
        </form>
        <a href="products" class="btn">Continue Shopping</a>
    </div>
</body>
</html>
