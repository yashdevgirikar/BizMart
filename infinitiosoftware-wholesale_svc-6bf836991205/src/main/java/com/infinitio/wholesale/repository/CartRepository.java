package com.infinitio.wholesale.repository;

import com.infinitio.wholesale.enums.ActiveInd;
import com.infinitio.wholesale.model.Cart;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface CartRepository extends JpaRepository<Cart, String> {

    List<Cart> findByUser_UserIdAndActiveInd(String userId, ActiveInd activeInd);

    List<Cart> findByProduct_ProductIdAndActiveInd(String productId, ActiveInd activeInd);
}
