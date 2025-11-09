package com.infinitio.wholesale.repository;

import com.infinitio.wholesale.model.CartModel;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CartModelRepository extends JpaRepository<CartModel, String> {
}
