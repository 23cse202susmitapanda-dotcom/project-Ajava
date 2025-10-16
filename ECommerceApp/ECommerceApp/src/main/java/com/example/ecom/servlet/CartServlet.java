package com.example.ecom.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
 

@WebServlet({"/cart", "/cart/add", "/cart/update", "/cart/remove"})

public class CartServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    @Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	request.getRequestDispatcher("cart.jsp").forward(request, response);

	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String action = request.getServletPath();

        switch (action) {
            case "/cart/add":
                // TODO: Add product to cart
                break;
            case "/cart/update":
                // TODO: Update cart quantity
                break;
            case "/cart/remove":
                // TODO: Remove product from cart
                break;
            default:
                break;
        }

        response.sendRedirect("cart.jsp");

	}

}
