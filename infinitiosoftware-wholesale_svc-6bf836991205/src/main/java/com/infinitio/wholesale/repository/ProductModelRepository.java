package com.infinitio.wholesale.repository;

import com.infinitio.wholesale.model.ProductModel;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ProductModelRepository extends JpaRepository<ProductModel, String> {

    List<ProductModel> findByProduct_ProductId(String productId);

}
