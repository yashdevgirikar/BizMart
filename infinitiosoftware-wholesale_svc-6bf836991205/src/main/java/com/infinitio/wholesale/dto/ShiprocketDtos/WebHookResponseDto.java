package com.infinitio.wholesale.dto.ShiprocketDtos;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Builder
@Data
@AllArgsConstructor
@NoArgsConstructor
public class WebHookResponseDto {

    private String awb;
    private String courier_name;
    private String current_status;
    private int current_status_id;
    private String shipment_status;
    private int shipment_status_id;
    private String current_timestamp;
    private String order_id;
    private int sr_order_id;
    private String awb_assigned_date;
    private String pickup_scheduled_date;
    private String etd;
    private List<ScansResponseDto> scans;
    private int is_return;
    private int channel_id;
    private String pod_status;
    private String pod;

}
