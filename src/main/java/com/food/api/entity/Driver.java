package com.food.api.entity;

import com.food.api.common.BaseEntity;
import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;
/**
* @description: 外卖员管理实体类
* @author: xican
* @create: 2025.01.18 17:43:15
*/
@Data
@AllArgsConstructor
@NoArgsConstructor
@ToString
public class Driver extends BaseEntity {

    /**
    * 外卖员编号
    */
    private Long id;
    /**
    * 外卖员名称
    */
    private String driverName;
    /**
    * 外卖员性别
    */
    private Integer driverSex;
    /**
    * 外卖员年龄
    */
    private Integer driverAge;
    /**
    * 手机号
    */
    private String driverTel;
    /**
    * 登录账号
    */
    private String driverAccount;
    /**
    * 登录密码
    */
    private String driverPassword;
    /**
    * 头像
    */
    private String driverImg;
    /**
    * 创建时间
    */
    @JsonFormat(pattern="yyyy-MM-dd HH:mm:ss", timezone = "GMT+8")
    private Date createTime;


}
