package com.food.api.entity;

import com.food.api.common.BaseEntity;
import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;
/**
* @description: 服务员管理实体类
* @author: xican
* @create: 2025.01.18 17:43:15
*/
@Data
@AllArgsConstructor
@NoArgsConstructor
@ToString
public class Waiter extends BaseEntity {

    /**
    * 服务员编号
    */
    private Long id;
    /**
    * 服务员名称
    */
    private String waiterName;
    /**
    * 服务员性别
    */
    private Integer waiterSex;
    /**
    * 服务员年龄
    */
    private Integer waiterAge;
    /**
    * 手机号
    */
    private String waiterTel;
    /**
    * 登录账号
    */
    private String waiterAccount;
    /**
    * 登录密码
    */
    private String waiterPassword;
    /**
    * 头像
    */
    private String waiterImg;
    /**
    * 创建时间
    */
    @JsonFormat(pattern="yyyy-MM-dd HH:mm:ss", timezone = "GMT+8")
    private Date createTime;


}
