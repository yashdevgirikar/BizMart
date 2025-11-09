package com.infinitio.wholesale.utility;

import com.infinitio.wholesale.enums.ActiveInd;
import com.infinitio.wholesale.enums.UserRole;
import com.infinitio.wholesale.model.Role;
import com.infinitio.wholesale.model.User;
import com.infinitio.wholesale.repository.RoleRepository;
import com.infinitio.wholesale.repository.UserRepository;
import com.infinitio.wholesale.service.ShipRocketService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Component;

import java.util.Collections;
import java.util.List;

@Component
public class MyCommandLineRunner implements CommandLineRunner {

    private final RoleRepository roleRepo;
    private final UserRepository userRepository;

    @Autowired
    private BCryptPasswordEncoder bCryptPasswordEncoder;

    private ShipRocketService shipRocketService;

    Logger logger = LoggerFactory.getLogger(MyCommandLineRunner.class);

    public MyCommandLineRunner(RoleRepository roleRepo, UserRepository userRepository, ShipRocketService shipRocketService) {
        this.roleRepo = roleRepo;
        this.userRepository = userRepository;
        this.shipRocketService = shipRocketService;
    }

    @Override
    public void run(String... args) throws Exception {
        saveSuperAdmin();
    }

    public void saveSuperAdmin() {
        List<Role> existingRoles = roleRepo.findAll();
        if (existingRoles.isEmpty()) {
            UserRole[] rolls = new UserRole[]{UserRole.BUYER, UserRole.SELLER};
            for (UserRole rollName : rolls) {
                Role role = new Role();
                role.setRoleName(rollName);
                roleRepo.save(role);
            }
            User employee = User.builder()
//                    .userName("SUPERUSER")
                    .email("infinitiosoftware@gmail.com")
                    .firstName("Akshay")
                    .lastName("Gujar")
                    .mobileNumber("7888106030")
                    .activeInd(ActiveInd.A)
                    .password(bCryptPasswordEncoder.encode("Admin@123"))
                    .role(Collections.singleton(roleRepo.findByRoleName(UserRole.SELLER)))
                    .build();
            userRepository.save(employee);
        } else {
            logger.info("roles not inserted");
        }


        try {
//            shipRocketService.generateApiToken();
        } catch (Exception e) {
            logger.info(" Exception occur in FirebaseConfig while Generating token {} :", e.getMessage());
        }


    }
}
