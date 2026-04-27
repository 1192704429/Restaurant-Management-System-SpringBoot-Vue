package com.food.api.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.food.api.dto.ReservationDTO;
import java.util.List;
/**
* @description: 预约管理业务层接口
* @author: xican
* @create: 2025.01.18 17:43:15
*/
public interface ReservationService extends IService<ReservationDTO> {

    /**
    * 默认分页方法
    * @param reservationDTO
    * @return
    */
    Page<ReservationDTO> basePage(ReservationDTO reservationDTO);


    /**
    * 根据XML中的sql语句进行查询
    * @param reservationDTO
    * @return
    */
    List<ReservationDTO> findList(ReservationDTO reservationDTO);

}
