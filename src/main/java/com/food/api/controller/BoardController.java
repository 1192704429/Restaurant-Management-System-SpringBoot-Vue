package com.food.api.controller;

import com.food.api.common.BaseController;
import com.food.api.common.ReturnMsg;
import com.food.api.dto.BoardDTO;
import com.food.api.service.BoardService;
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
* @description: 餐桌对外接口层
* @author: xican
* @create: 2025.01.18 17:43:15
*/
@RestController
@RequestMapping("/board")
public class BoardController extends BaseController<BoardService, BoardDTO> {


    @Override
    @Resource(name = "boardService")
    protected void setBaseService(BoardService boardService) {
        this.baseService = boardService;
    }

    /**
    * 默认分页查询
    * @param boardDTO
    * @return
    */
    @PostMapping("/page")
    public ReturnMsg page(@RequestBody BoardDTO boardDTO) {
        return ReturnMsg.ok(baseService.basePage(boardDTO));
    }

    /**
    * 根据XML中的sql语句进行查询
    * @param boardDTO
    * @return
    */
    @PostMapping(value = "/findList")
    public ReturnMsg findList(@RequestBody BoardDTO boardDTO) {
        return ReturnMsg.ok(baseService.findList(boardDTO));
    }

    @Override
    protected void beforeSave(BoardDTO entity) throws Exception {
        entity.setCreateTime(new Date());
        super.beforeSave(entity);
    }

}

