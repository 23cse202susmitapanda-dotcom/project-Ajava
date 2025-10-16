package com.example.ecom.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;


@WebServlet({"/checkout", "/order/place"})

public class Checkout extends HttpServlet {
	private static final long serialVersionUID = 1L;
   @Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 request.getRequestDispatcher("checkout.jsp").forward(request, response);
    }

	
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		  String address = request.getParameter("address");
	        String paymentMode = request.getParameter("payment");

	        // TODO: Save order + payment info to DB (transaction-safe)

	        response.sendRedirect("order-confirmation.jsp");

	}

}
