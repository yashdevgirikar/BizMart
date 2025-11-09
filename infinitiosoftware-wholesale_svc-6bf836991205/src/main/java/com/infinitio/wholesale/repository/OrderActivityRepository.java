package com.infinitio.wholesale.repository;

import com.infinitio.wholesale.model.Order;
import com.infinitio.wholesale.model.OrderActivity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface OrderActivityRepository extends JpaRepository<OrderActivity, String> {

    List<OrderActivity> findByOrder_OrderIdOrderByCreatedDateDesc(String orderId);

    Optional<OrderActivity> findTopByOrder_OrderIdOrderByCreatedDateDesc(String orderId);
}
