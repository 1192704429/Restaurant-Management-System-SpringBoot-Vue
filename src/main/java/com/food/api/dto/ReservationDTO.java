package com.food.api.dto;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import com.food.api.entity. Reservation;
import lombok.Data;
import lombok.ToString;
import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;

/**
* @description: 预约管理数据传输层
* @author: xican
* @create: 2025.01.18 17:43:15
*/
@Data
@ToString
@TableName("reservation")
public class ReservationDTO extends Reservation {

    /**
    * 昵称
    */
    @TableField(exist = false)
    private String nickName;
    /**
    * 联系方式
    */
    @TableField(exist = false)
    private String tel;
    /**
    * 餐桌名称
    */
    @TableField(exist = false)
    private String boardName;

}
