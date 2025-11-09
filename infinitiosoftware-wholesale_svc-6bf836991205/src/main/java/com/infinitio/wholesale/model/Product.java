package com.infinitio.wholesale.model;

import com.infinitio.wholesale.enums.ActiveInd;
import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.Comment;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;
import org.springframework.data.annotation.CreatedBy;
import org.springframework.data.annotation.LastModifiedBy;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;

@Data
@NoArgsConstructor
@Entity
@Table(name = "products")
public class Product {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "PRODUCT_ID")
    private String productId;

    private String name;

    private BigDecimal sellingPrice;
    private BigDecimal mrp;
    private Integer moq;
    private Double rating;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "category_id")
    private Category category;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "subcategory_id")
    private Category subcategory;

//    @ElementCollection
//    @CollectionTable(name = "product_images", joinColumns = @JoinColumn(name = "product_id"))
//    @Column(name = "image_url")
//    private List<String> imageUrls;


    @OneToMany(mappedBy = "product")
    private List<Image> productImages;


    @OneToMany(mappedBy = "product", cascade = CascadeType.ALL)
    private List<ProductModel> modelList;


    @Column(name = "TAX")
    private Double tax;

    @Column(name = "PRODUCT_SKU")
    private String productSku;

    @Column(name = "STOCK_QUANTITY")
    private Integer stockQuantity;

    @Column(name = "WEIGHT_IN_GRAMS")
    private Double weightInGrams;

    @Column(name = "VISIBLE_STATUS")
    private String visibleStatus;

    @Column(name = "DESCRIPTION", columnDefinition = "TEXT")
    private String description;


    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "user_id")
    private User user;


    // common fields
    @CreatedBy
    @Column(name = "CREATED_BY")
    private String createdBy;

    @CreationTimestamp
    @Column(name = "CREATED_DATE")
    private Date cratedDate;

    @LastModifiedBy
    @Column(name = "LAST_MODIFIED_BY")
    private String lastModifiedBy;

    @UpdateTimestamp
    @Column(name = "LAST_MODIFIED_DATE")
    private Date lastModifiedDate;

    @Comment(value = "System")
    @Column(name = "COMMENT")
    private String comment;

    @Enumerated(EnumType.STRING)
    @Column(name = "ACTIVE_IND")
    private ActiveInd activeInd;

}
