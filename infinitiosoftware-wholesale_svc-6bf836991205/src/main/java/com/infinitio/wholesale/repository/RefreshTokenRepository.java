package com.infinitio.wholesale.repository;

import com.infinitio.wholesale.model.RefreshToken;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface RefreshTokenRepository extends JpaRepository<RefreshToken, Long> {


    Optional<RefreshToken> findRefreshTokenByToken(String token);

    @Query("from RefreshToken where userId.id= :u")
    Optional<RefreshToken> findRefreshTokenByUserId(String u);

    Optional<RefreshToken> findTopByShipRocketTokenOrderByExpiryDateDesc(Boolean shipRocketToken);


}
