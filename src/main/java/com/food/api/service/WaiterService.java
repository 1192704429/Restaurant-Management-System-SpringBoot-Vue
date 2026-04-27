package com.food.api.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.food.api.dto.WaiterDTO;
import java.util.List;
/**
* @description: 服务员管理业务层接口
* @author: xican
* @create: 2025.01.18 17:43:15
*/
public interface WaiterService extends IService<WaiterDTO> {

    /**
    * 默认分页方法
    * @param waiterDTO
    * @return
    */
    Page<WaiterDTO> basePage(WaiterDTO waiterDTO);


    /**
    * 根据XML中的sql语句进行查询
    * @param waiterDTO
    * @return
    */
    List<WaiterDTO> findList(WaiterDTO waiterDTO);

}
