<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Products</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background: #f4f4f9;
        }
        h1 {
            text-align: center;
            margin-bottom: 30px;
            color: #2c3e50;
        }
        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }
        .product-card {
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            padding: 20px;
            text-align: center;
            transition: transform 0.2s ease;
        }
        .product-card:hover {
            transform: translateY(-5px);
        }
        .product-name {
            font-size: 1.2rem;
            font-weight: bold;
            color: #34495e;
            margin-bottom: 10px;
        }
        .product-price {
            color: #1abc9c;
            font-size: 1.1rem;
            margin-bottom: 15px;
        }
        .btn, button {
            display: inline-block;
            padding: 10px 15px;
            margin: 5px;
            background: #1abc9c;
            color: #fff;
            border: none;
            border-radius: 5px;
            font-size: 0.95rem;
            cursor: pointer;
            text-decoration: none;
            transition: background 0.3s ease;
        }
        .btn:hover, button:hover {
            background: #16a085;
        }
        input[name="quantity"] {
            width: 50px;
            padding: 6px;
            margin-right: 8px;
            text-align: center;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        @media (max-width: 480px) {
            .product-card {
                padding: 15px;
            }
            .product-name {
                font-size: 1rem;
            }
            .btn, button {
                font-size: 0.85rem;
                padding: 8px 12px;
            }
        }
    </style>
</head>
<body>
    <h1>Products</h1>

    <div class="product-grid">
        <!-- ✅ Hardcoded Products -->
        <div class="product-card">
            <div class="product-name">Laptop</div>
            <div class="product-price">₹50,000</div>
            <div class="product-actions">
                <a href="product?id=1" class="btn">View</a>
                <form method="post" action="CartServlet" style="display:inline">
                    <input type="hidden" name="action" value="add"/>
                    <input type="hidden" name="productId" value="1"/>
                    <input name="quantity" value="1"/>
                    <button type="submit">Add to Cart</button>
                </form>
            </div>
        </div>

        <div class="product-card">
            <div class="product-name">Headphones</div>
            <div class="product-price">₹1,500</div>
            <div class="product-actions">
                <a href="product?id=2" class="btn">View</a>
                <form method="post" action="cart" style="display:inline">
                    <input type="hidden" name="action" value="add"/>
                    <input type="hidden" name="productId" value="2"/>
                    <input name="quantity" value="1"/>
                    <button type="submit">Add to Cart</button>
                </form>
            </div>
        </div>

        <div class="product-card">
            <div class="product-name">Smartphone</div>
            <div class="product-price">₹25,000</div>
            <div class="product-actions">
                <a href="product?id=3" class="btn">View</a>
                <form method="post" action="cart" style="display:inline">
                    <input type="hidden" name="action" value="add"/>
                    <input type="hidden" name="productId" value="3"/>
                    <input name="quantity" value="1"/>
                    <button type="submit">Add to Cart</button>
                </form>
            </div>
        </div>
    </div>
</body>
</html>
