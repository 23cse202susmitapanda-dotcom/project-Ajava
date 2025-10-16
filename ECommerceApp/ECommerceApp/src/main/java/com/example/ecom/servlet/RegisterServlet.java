package com.example.ecom.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/user/register")

public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
     
	
     
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // TODO: Save user to DB (hash password before storing)

        response.sendRedirect("login.jsp"); // redirect to login page
    
	}

}
