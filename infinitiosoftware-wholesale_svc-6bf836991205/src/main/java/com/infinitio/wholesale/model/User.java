package com.infinitio.wholesale.model;

import com.infinitio.wholesale.abstracts.AbstractEntity;
import jakarta.persistence.*;
import lombok.*;
import lombok.experimental.SuperBuilder;


import java.util.Collection;
import java.util.Date;
import java.util.List;

@Entity
@SuperBuilder
@AllArgsConstructor
@NoArgsConstructor
@Data
public class User extends AbstractEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "USER_ID", nullable = false, updatable = false) // FIXED
    private String userId;

    @Column(name = "FIRST_NAME")
    private String firstName;

    @Column(name = "LAST_NAME")
    private String lastName;

    @Column(name = "USER_NAME")
    private String userName;

    @Column(name = "PASSWORD")
    private String password;

    @Column(name = "revpwd")
    private String revpwd;

    @Column(name = "EMAIL", unique = true)
    private String email;

    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "IMAGE_ID")
    private Image image;


    @OneToMany(mappedBy = "seller", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<Order> orderList;


    @OneToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "ADDRESS_ID")
    private Address address;


    @ManyToMany(fetch = FetchType.EAGER)
    @JoinTable(
            name = "ROLE_JUNCTION",
            joinColumns = @JoinColumn(name = "USER_ID", nullable = false),
            inverseJoinColumns = @JoinColumn(name = "ROLE_ID", nullable = false) // FIXED typo ROLe_ID → ROLE_ID
    )
    private Collection<Role> role;

    @Column(name = "MOBILE_NUMBER")
    private String mobileNumber;

    @Column(name = "DOB")
    private Date dob;

    @Column(name = "GENDER")
    private String gender;

    @OneToMany(mappedBy = "user", orphanRemoval = true)
    private Collection<Address> addresses;

    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<Product> productList;

}
