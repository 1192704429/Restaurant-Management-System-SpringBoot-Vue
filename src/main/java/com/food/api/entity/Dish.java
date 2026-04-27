package com.food.api.entity;

import com.food.api.common.BaseEntity;
import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;
/**
* @description: 菜品实体类
* @author: xican
* @create: 2025.01.18 17:43:15
*/
@Data
@AllArgsConstructor
@NoArgsConstructor
@ToString
public class Dish extends BaseEntity {

    /**
    * 菜品编号
    */
    private Long id;
    /**
    * 菜品名称
    */
    private String dishName;
    /**
    * 菜品图片
    */
    private String dishImg;
    /**
    * 菜品简介
    */
    private String dishInfo;
    /**
    * 口味
    */
    private String taste;
    /**
    * 价格
    */
    private String price;
    /**
    * 创建时间
    */
    @JsonFormat(pattern="yyyy-MM-dd HH:mm:ss", timezone = "GMT+8")
    private Date createTime;
    /**
    * 状态
    */
    private Integer status;
    /**
    * 所属分类
    */
    private Long typeId;


}
