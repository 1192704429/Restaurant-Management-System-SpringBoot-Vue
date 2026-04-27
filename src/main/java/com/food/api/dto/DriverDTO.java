package com.food.api.dto;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import com.food.api.entity. Driver;
import lombok.Data;
import lombok.ToString;

/**
* @description: 外卖员管理数据传输层
* @author: xican
* @create: 2025.01.18 17:43:15
*/
@Data
@ToString
@TableName("driver")
public class DriverDTO extends Driver {


}
