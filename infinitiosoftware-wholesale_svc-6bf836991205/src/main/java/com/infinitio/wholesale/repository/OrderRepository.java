package com.infinitio.wholesale.repository;

import com.infinitio.wholesale.enums.ActiveInd;
import com.infinitio.wholesale.model.Order;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface OrderRepository extends JpaRepository<Order, String> {
    Page<Order> findByUser_UserIdAndActiveInd(String userId, ActiveInd activeInd, PageRequest createdDate);

    Page<Order> findByUser_UserIdAndOrderStatusAndActiveInd(String userId,String status, ActiveInd activeInd, PageRequest createdDate);

    Optional<Order> findByOrderIdAndActiveInd(String orderId, ActiveInd activeInd);

    Page<Order> findAllByActiveInd(ActiveInd activeInd, Pageable pageable);

    Page<Order> findBySeller_UserIdAndActiveInd(String sellerId, ActiveInd activeInd, Pageable pageable);

    Page<Order> findBySeller_UserIdAndOrderStatusAndActiveInd(String sellerId,String status, ActiveInd activeInd, Pageable pageable);

}
