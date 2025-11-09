package com.infinitio.wholesale.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.experimental.SuperBuilder;

import java.time.Instant;

@Data
@AllArgsConstructor
@NoArgsConstructor
@SuperBuilder
@Entity
@Table(name = "REFRESH_TOKEN")
public class RefreshToken {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private String id;

    @Column(name = "RefreshToken", columnDefinition = "TEXT")
    private String token;

    @Column(name = "expiryDate")
    private Instant expiryDate;

    @Column(name = "SHIP_ROCKET_TOKEN")
    private Boolean shipRocketToken = Boolean.FALSE;

    @OneToOne
    @JoinColumn(name = "USER_ID", referencedColumnName = "USER_ID")
    private User userId;
}
