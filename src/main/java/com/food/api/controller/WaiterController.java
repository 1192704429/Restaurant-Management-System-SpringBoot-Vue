package com.food.api.controller;

import com.food.api.common.BaseController;
import com.food.api.common.ReturnMsg;
import com.food.api.dto.WaiterDTO;
import com.food.api.service.WaiterService;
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
* @description: 服务员管理对外接口层
* @author: xican
* @create: 2025.01.18 17:43:15
*/
@RestController
@RequestMapping("/waiter")
public class WaiterController extends BaseController<WaiterService, WaiterDTO> {


    @Override
    @Resource(name = "waiterService")
    protected void setBaseService(WaiterService waiterService) {
        this.baseService = waiterService;
    }

    /**
    * 默认分页查询
    * @param waiterDTO
    * @return
    */
    @PostMapping("/page")
    public ReturnMsg page(@RequestBody WaiterDTO waiterDTO) {
        return ReturnMsg.ok(baseService.basePage(waiterDTO));
    }

    /**
    * 根据XML中的sql语句进行查询
    * @param waiterDTO
    * @return
    */
    @PostMapping(value = "/findList")
    public ReturnMsg findList(@RequestBody WaiterDTO waiterDTO) {
        return ReturnMsg.ok(baseService.findList(waiterDTO));
    }

    @Override
    protected void beforeSave(WaiterDTO entity) throws Exception {
        entity.setCreateTime(new Date());
        super.beforeSave(entity);
    }

}

