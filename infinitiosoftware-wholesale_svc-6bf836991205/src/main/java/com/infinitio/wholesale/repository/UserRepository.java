package com.infinitio.wholesale.repository;

import com.infinitio.wholesale.model.User;
import com.infinitio.wholesale.enums.ActiveInd;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.Date;
import java.util.Optional;

@Repository
public interface UserRepository extends JpaRepository<User, String> {
    Optional<User> findByUserNameAndActiveInd(String userName, ActiveInd activeInd);

    @Query(value = "from User where email =:email")
    Optional<User> findByEmail(String email);

    Optional<User> findByEmailAndActiveInd(String email, ActiveInd activeInd);

    Optional<User> findByMobileNumberOrDobAndActiveInd(String mobileNumber, Date dob, ActiveInd activeInd);

    Optional<User> findByUserId(String userId);

    Optional<User> findByUserIdAndActiveInd(String userId, ActiveInd activeInd);

    Boolean existsByEmailAndActiveInd(String email, ActiveInd activeInd);

    Boolean existsByUserNameAndActiveInd(String email, ActiveInd activeInd);

}
