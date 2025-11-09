package com.infinitio.wholesale.dto.ShiprocketDtos.responses.generateAWB;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Builder
@AllArgsConstructor
@NoArgsConstructor
@Data
public class ActualAWBResponse {

    private int courier_company_id;
    private String awb_code;
    private int cod;
    private String order_id;
    private String shipment_id;
    private int awb_code_status;
    private AssignedDateTime assigned_date_time;
    private double applied_weight;
    private int company_id;
    private String courier_name;
    private String child_courier_name;
    private String pickup_scheduled_date;
    private String routing_code;
    private String rto_routing_code;
    private String invoice_no;
    private String transporter_id;
    private String transporter_name;
    private ShippedByResponseDto shipped_by;

}
