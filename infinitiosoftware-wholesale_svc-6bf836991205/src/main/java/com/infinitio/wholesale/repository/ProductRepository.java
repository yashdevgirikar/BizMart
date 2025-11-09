package com.infinitio.wholesale.repository;

import com.infinitio.wholesale.enums.ActiveInd;
import com.infinitio.wholesale.model.Product;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface ProductRepository extends JpaRepository<Product, String> {

    Optional<Product> findByProductIdAndActiveInd(String productId, ActiveInd activeInd);

    @Query(value = "SELECT * FROM products where active_ind = 'A'  ORDER BY RAND() LIMIT 10", nativeQuery = true)
    List<Product> findRandomProducts();

    @Query(value = "SELECT * FROM products where active_ind = 'A' and category_id = :categoryId ORDER BY RAND() LIMIT 10", nativeQuery = true)
    List<Product> findRandomProductsOfCategory(String categoryId);


    // when category Id provided and searching false
    Page<Product> findBySubcategory_CategoryIdAndActiveInd(String categoryId, ActiveInd activeInd, Pageable pageable);

    // when no categoryId provided and searching true
    Page<Product> findByActiveIndAndNameContaining(ActiveInd activeInd, String name, Pageable pageable);


    //    variation of above query for fetching seller wise products means
//    when the searching is true and no category and seller wise product fetching
    Page<Product> findByActiveIndAndNameContainingAndUser_UserId(ActiveInd activeInd, String name, String sellerId, Pageable pageable);

    // when no category_id not provided and searching false
    Page<Product> findByActiveIndOrderByLastModifiedDate(ActiveInd activeInd, Pageable pageable);


    // variation of above query to fetch the products when searching is false and category not provided
    // means when the seller is logged in and wants to see  its own products , and clicks on show my products
    // then this api will fire
//    condition : no searching , no category , fetch by seller :true
    Page<Product> findByActiveIndAndUser_UserIdOrderByLastModifiedDate(ActiveInd activeInd, String sellerId, Pageable pageable);


    //    when category_id provided and searching also true
    Page<Product> findBySubcategory_CategoryIdAndActiveIndAndNameContaining(String categoryId, ActiveInd activeInd, String name, Pageable pageable);


}
