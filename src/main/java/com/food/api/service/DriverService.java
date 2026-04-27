package com.food.api.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.food.api.dto.DriverDTO;
import java.util.List;
/**
* @description: 外卖员管理业务层接口
* @author: xican
* @create: 2025.01.18 17:43:15
*/
public interface DriverService extends IService<DriverDTO> {

    /**
    * 默认分页方法
    * @param driverDTO
    * @return
    */
    Page<DriverDTO> basePage(DriverDTO driverDTO);


    /**
    * 根据XML中的sql语句进行查询
    * @param driverDTO
    * @return
    */
    List<DriverDTO> findList(DriverDTO driverDTO);

}
