package com.food.api.controller;

import com.food.api.common.BaseController;
import com.food.api.common.ReturnMsg;
import com.food.api.dto.DriverDTO;
import com.food.api.service.DriverService;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import javax.annotation.Resource;
import java.io.IOException;
import org.springframework.beans.factory.annotation.Autowired;
import java.util.ArrayList;
import java.util.List;
import com.food.api.common.BaseSelectEntity;
import cn.hutool.core.collection.CollectionUtil;
import java.util.Date;
/**
* @description: 外卖员管理对外接口层
* @author: xican
* @create: 2025.01.18 17:43:15
*/
@RestController
@RequestMapping("/driver")
public class DriverController extends BaseController<DriverService, DriverDTO> {


    @Override
    @Resource(name = "driverService")
    protected void setBaseService(DriverService driverService) {
        this.baseService = driverService;
    }

    /**
    * 默认分页查询
    * @param driverDTO
    * @return
    */
    @PostMapping("/page")
    public ReturnMsg page(@RequestBody DriverDTO driverDTO) {
        return ReturnMsg.ok(baseService.basePage(driverDTO));
    }

    /**
    * 根据XML中的sql语句进行查询
    * @param driverDTO
    * @return
    */
    @PostMapping(value = "/findList")
    public ReturnMsg findList(@RequestBody DriverDTO driverDTO) {
        return ReturnMsg.ok(baseService.findList(driverDTO));
    }

    @Override
    protected void beforeSave(DriverDTO entity) throws Exception {
        entity.setCreateTime(new Date());
        super.beforeSave(entity);
    }

}

