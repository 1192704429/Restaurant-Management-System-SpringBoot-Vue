package com.food.api.service.impl;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.food.api.dao.WaiterDao;
import com.food.api.dto.WaiterDTO;
import com.food.api.service.WaiterService;
import org.springframework.stereotype.Service;

import java.util.List;

/**
* @description: 服务员管理业务层实现类
* @author: xican
* @create: 2025.01.18 17:43:15
*/
@Service("waiterService")
public class WaiterServiceImpl extends ServiceImpl<WaiterDao, WaiterDTO> implements WaiterService {

    @Override
    public Page<WaiterDTO> basePage(WaiterDTO waiterDTO) {
        if (null != waiterDTO.getCurrent() && null != waiterDTO.getPageSize())
            waiterDTO.setCurrent((waiterDTO.getCurrent() - 1) * waiterDTO.getPageSize());
        List<WaiterDTO> list = this.baseMapper.findList(waiterDTO);
        int count = this.baseMapper.findPageCount(waiterDTO);
        Page<WaiterDTO> page = new Page<>();
        page.setTotal(count);
        page.setRecords(list);
        return page;
    }

    @Override
    public List<WaiterDTO> findList(WaiterDTO waiterDTO) {
        return this.baseMapper.findList(waiterDTO);
    }

}
