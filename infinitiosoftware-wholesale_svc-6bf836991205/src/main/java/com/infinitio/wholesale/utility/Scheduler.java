package com.infinitio.wholesale.utility;


import com.infinitio.wholesale.service.ShipRocketService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;

public class Scheduler {

    private final ShipRocketService shipRocketService;
    private final Logger logger = LoggerFactory.getLogger(Scheduler.class);

    @Autowired
    public Scheduler(ShipRocketService shipRocketService) {
        this.shipRocketService = shipRocketService;
    }

    @Scheduled(fixedRate = 777600000) // 9 days
    public void executeTask() throws Exception {

        logger.info("Token is about to expire, generating a new token...");
        shipRocketService.generateApiToken();

    }
}