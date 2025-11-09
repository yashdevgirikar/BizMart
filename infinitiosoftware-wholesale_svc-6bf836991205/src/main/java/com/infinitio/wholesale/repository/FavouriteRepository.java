package com.infinitio.wholesale.repository;

import com.infinitio.wholesale.enums.ActiveInd;
import com.infinitio.wholesale.model.Favourite;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface FavouriteRepository extends JpaRepository<Favourite, String> {

    List<Favourite> findByUser_UserIdAndActiveInd(String userId, ActiveInd activeInd);

    Optional<Favourite> findByUser_UserIdAndProduct_ProductIdAndActiveInd(String userId,String productId,ActiveInd activeInd);
}
