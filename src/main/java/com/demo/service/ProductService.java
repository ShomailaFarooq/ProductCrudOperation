package com.demo.service;

import java.util.List;

import com.demo.beans.Category;
import com.demo.beans.Product;

public interface ProductService {

	List<Category> getAllCategory();

	String getProductsByCategory(int cid);

	List<Product> getAllProducts();

	void addProduct(Product p);

	Product getById(int pid);

	boolean updateProduct(Product p);

	

}