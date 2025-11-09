package com.infinitio.wholesale.repository;

import com.infinitio.wholesale.enums.ActiveInd;
import com.infinitio.wholesale.model.Address;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface AddressRepository extends JpaRepository<Address, String> {
    List<Address> findByUser_UserId(String userId);

    Optional<Address> findByAddressIdAndActiveInd(String addressId, ActiveInd activeInd);


}
