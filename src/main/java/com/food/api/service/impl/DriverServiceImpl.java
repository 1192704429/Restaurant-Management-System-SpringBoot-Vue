package com.food.api.service.impl;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.food.api.dao.DriverDao;
import com.food.api.dto.DriverDTO;
import com.food.api.service.DriverService;
import org.springframework.stereotype.Service;

import java.util.List;

/**
* @description: 外卖员管理业务层实现类
* @author: xican
* @create: 2025.01.18 17:43:15
*/
@Service("driverService")
public class DriverServiceImpl extends ServiceImpl<DriverDao, DriverDTO> implements DriverService {

    @Override
    public Page<DriverDTO> basePage(DriverDTO driverDTO) {
        if (null != driverDTO.getCurrent() && null != driverDTO.getPageSize())
            driverDTO.setCurrent((driverDTO.getCurrent() - 1) * driverDTO.getPageSize());
        List<DriverDTO> list = this.baseMapper.findList(driverDTO);
        int count = this.baseMapper.findPageCount(driverDTO);
        Page<DriverDTO> page = new Page<>();
        page.setTotal(count);
        page.setRecords(list);
        return page;
    }

    @Override
    public List<DriverDTO> findList(DriverDTO driverDTO) {
        return this.baseMapper.findList(driverDTO);
    }

}
