package com.infinitio.wholesale.model;

import com.infinitio.wholesale.enums.ActiveInd;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import java.util.Date;


/**
 * @author Abhay Sonwane
 * @implNote : This entity contains the activity related to order such as
 * Manifest Generated , Picked Up , Shipper , In Transit
 * when the webhook will get a response , these entities we will add in the database
 * related to an Order
 * @see Order
 */
@Entity
@AllArgsConstructor
@NoArgsConstructor
@Builder
@Data
public class OrderActivity {


    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "ORDER_ACTIVITY_UUID", nullable = false, updatable = false)
    private String orderActivityUUID;

    @Column(name = "ACTIVITY")
    private String activity;

    @Column(name = "DATE")
    private String date;

    @Column(name = "LOCATION")
    private String location;

    @Column(name = "SR_STATUS")
    private String srStatus;

    @Column(name = "SR_STATUS_LABEL")
    private String srStatusLabel;

    @Column(name = "STATUS")
    private String status;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "ORDER_ID", referencedColumnName = "ORDER_ID")
    private Order order;

    //    auditory fields

    @Enumerated(EnumType.STRING)
    @Column(name = "ACTIVE_IND")
    private ActiveInd activeInd = ActiveInd.A;

    @CreationTimestamp
    @Column(name = "CREATED_DATE")
    private Date createdDate;

    @Column(name = "CREATED_BY")
    private String createdBy;

    @Column(name = "LAST_MODIFIED_BY")
    private String lastModifiedBy;

    @UpdateTimestamp
    @Column(name = "LAST_MODIFIED_DATE")
    private Date lastModifiedDate;

    @Column(name = "COMMENT")
    private String comment;


}
