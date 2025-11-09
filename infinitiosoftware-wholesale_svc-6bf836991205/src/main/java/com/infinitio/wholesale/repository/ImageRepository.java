package com.infinitio.wholesale.repository;


import com.infinitio.wholesale.enums.ActiveInd;
import com.infinitio.wholesale.model.Image;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface ImageRepository extends JpaRepository<Image, String> {

    Optional<Image> findByImageIDAndActiveInd(String imageId, ActiveInd activeInd);

//    Optional<Image> findByEmployee_EmployeeIdAndActiveInd(String employeeId, ActiveInd activeInd);

//    List<Image> findByTask_TaskId(String taskUUID);

//    List<Image> findByTask_TaskIdAndActiveInd(String taskUUID, ActiveInd activeInd);

//    Optional<Image> findByFileNameAndTask_TaskIdAndActiveInd(String filename, String taskId, ActiveInd activeInd);

//    Optional<Image> findByFileNameAndClient_ClientUUIDAndActiveInd(String filename, String clientUUID, ActiveInd activeInd);


//    List<Image> findByEmployeeIsNotNullAndActiveIndAndEmployee_Company_CompanyId(ActiveInd activeInd, String companyId);

//    List<Image> findByClient_ClientUUIDAndActiveInd(String clientUUID, ActiveInd activeInd);


//    Optional<Image> findByIdAndActiveInd(String fileId, ActiveInd activeInd);
}
