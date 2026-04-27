package com.food.api.service.impl;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.food.api.dao.ReservationDao;
import com.food.api.dto.ReservationDTO;
import com.food.api.service.ReservationService;
import org.springframework.stereotype.Service;

import java.util.List;

/**
* @description: 预约管理业务层实现类
* @author: xican
* @create: 2025.01.18 17:43:15
*/
@Service("reservationService")
public class ReservationServiceImpl extends ServiceImpl<ReservationDao, ReservationDTO> implements ReservationService {

    @Override
    public Page<ReservationDTO> basePage(ReservationDTO reservationDTO) {
        if (null != reservationDTO.getCurrent() && null != reservationDTO.getPageSize())
            reservationDTO.setCurrent((reservationDTO.getCurrent() - 1) * reservationDTO.getPageSize());
        List<ReservationDTO> list = this.baseMapper.findList(reservationDTO);
        int count = this.baseMapper.findPageCount(reservationDTO);
        Page<ReservationDTO> page = new Page<>();
        page.setTotal(count);
        page.setRecords(list);
        return page;
    }

    @Override
    public List<ReservationDTO> findList(ReservationDTO reservationDTO) {
        return this.baseMapper.findList(reservationDTO);
    }

}
