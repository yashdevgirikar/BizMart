package com.infinitio.wholesale.repository;

import com.infinitio.wholesale.enums.ActiveInd;
import com.infinitio.wholesale.model.Category;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface CategoryRepository extends JpaRepository<Category, String> {

    Optional<Category> findByCategoryIdAndActiveInd(String categoryId, ActiveInd activeInd);

    List<Category> findByActiveIndAndParent_CategoryIdIsNull(ActiveInd activeInd);



    List<Category> findByActiveInd(ActiveInd activeInd);

}
