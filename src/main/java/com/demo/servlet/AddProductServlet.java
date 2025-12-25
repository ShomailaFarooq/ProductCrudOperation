package com.demo.servlet;

import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.demo.beans.Product;
import com.demo.service.ProductService;
import com.demo.service.ProductServiceImpl;

/**
 * Servlet implementation class AddProductServlet
 */
@WebServlet("/addProduct")
public class AddProductServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException,IOException {
	
		int pid=Integer.parseInt(request.getParameter("pid"));
		String nm=request.getParameter("pname");
		int qty=Integer.parseInt(request.getParameter("qty"));
	    double price=Double.parseDouble(request.getParameter("price"));
		String mfg=request.getParameter("pmfg");
		String type=request.getParameter("type");
		//String[] hobbies=request.getParameterValues("hb");//only checked values in array for select options
		SimpleDateFormat sdf=new SimpleDateFormat("dd-MM-yyyy");
		Date dt=null;
		try {
			dt=sdf.parse(mfg);
		} catch (ParseException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		Product p=new Product(pid,nm,qty,price,type,dt,1);
		ProductService pservice=new ProductServiceImpl();
		pservice.addProduct(p);
		RequestDispatcher rd=request.getRequestDispatcher("displayProduct");
		rd.forward(request,response);
	}

}
