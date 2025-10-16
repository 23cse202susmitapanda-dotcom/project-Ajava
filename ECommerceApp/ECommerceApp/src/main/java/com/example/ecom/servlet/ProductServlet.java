package com.example.ecom.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;


@WebServlet({"/products", "/product"})

public class ProductServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    @Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	String productId = request.getParameter("id");

        if (productId == null) {
            // TODO: Fetch all products from DB
            request.setAttribute("products", null);
            request.getRequestDispatcher("products.jsp").forward(request, response);
        } else {
            // TODO: Fetch single product details from DB
            request.setAttribute("product", null);
            request.getRequestDispatcher("product-details.jsp").forward(request, response);
        }
    }

}
