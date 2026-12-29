package com.hcl.spring_demo.repository;

import com.hcl.spring_demo.model.Product;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProductRepository

    extends JpaRepository<Product, Integer> {

    }


