package com.infinitio.wholesale.model;

import com.infinitio.wholesale.abstracts.AbstractEntity;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;


@Entity
@Table(name = "categories")
@Data
@NoArgsConstructor
public class Category extends AbstractEntity {

    @Id
    @Column(name = "CATEGORY_ID")
    @GeneratedValue(strategy = GenerationType.UUID)
    private String categoryId;

    @Column(nullable = false, length = 150)
    private String name;

    private String imageUrl;


    @OneToMany(mappedBy = "category")
    private List<Image> categoryImage;


    private String hsnCode;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "parent_id")
    private Category parent;

    @OneToMany(mappedBy = "parent", cascade = CascadeType.ALL)
    private List<Category> subcategories;

}
