package com.infinitio.wholesale.model;

import com.infinitio.wholesale.abstracts.AbstractEntity;
import jakarta.persistence.*;
import lombok.*;
import lombok.experimental.SuperBuilder;

import java.util.List;


@Entity
@Table(name = "ADDRESS")
@Data
@SuperBuilder
@AllArgsConstructor
@NoArgsConstructor
public class Address extends AbstractEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "ADDRESS_ID", nullable = false, updatable = false)
    private String addressId;

    @Column(name = "NAME")
    private String name; // e.g. Home / Office

    @Column(name = "CONTACT_INFO")
    private String contactInfo; // phone or email

    @Column(name = "BUILDING")
    private String building;

    @Column(name = "LOCALITY")
    private String locality;

    @Column(name = "CITY")
    private String city;

    @Column(name = "STATE")
    private String state;

    @Column(name = "COUNTRY")
    private String country;

    @Column(name = "PINCODE")
    private String pincode;

    // --- Relations ---
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "USER_ID", nullable = false) // FIXED: proper foreign key
    private User user;

    //    @OneToOne(fetch = FetchType.LAZY)
//    @JoinColumn(name = "ORDER_ID")
//    private Order order;

    @OneToMany(mappedBy = "address", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<Order> orderList;


}
