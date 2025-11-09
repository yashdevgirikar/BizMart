package com.infinitio.wholesale.repository;

import com.infinitio.wholesale.enums.RoleType;
import com.infinitio.wholesale.enums.UserRole;
import com.infinitio.wholesale.model.Role;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

@Repository
public interface RoleRepository extends JpaRepository<Role, Long> {
    @Query(value = "from Role where roleName = :userRole ")
    Role findByRoleName(UserRole userRole);
}
