package com.food.api.controller;

import com.food.api.common.BaseController;
import com.food.api.common.ReturnMsg;
import com.food.api.dto.ReservationDTO;
import com.food.api.service.ReservationService;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import com.food.api.common.BaseSelectEntity;

import java.util.ArrayList;

import com.food.api.service.UsersService;
import com.food.api.dto.UsersDTO;
import com.food.api.service.BoardService;
import com.food.api.dto.BoardDTO;

import javax.annotation.Resource;
import java.io.IOException;

import org.springframework.beans.factory.annotation.Autowired;

import java.util.ArrayList;
import java.util.List;

import com.food.api.common.BaseSelectEntity;
import cn.hutool.core.collection.CollectionUtil;

import java.util.Date;

/**
 * @description: 预约管理对外接口层
 * @author: xican
 * @create: 2025.01.18 17:43:15
 */
@RestController
@RequestMapping("/reservation")
public class ReservationController extends BaseController<ReservationService, ReservationDTO> {

    @Autowired
    private UsersService usersService;
    @Autowired
    private BoardService boardService;

    @Override
    @Resource(name = "reservationService")
    protected void setBaseService(ReservationService reservationService) {
        this.baseService = reservationService;
    }

    /**
     * 默认分页查询
     *
     * @param reservationDTO
     * @return
     */
    @PostMapping("/page")
    public ReturnMsg page(@RequestBody ReservationDTO reservationDTO) {
        return ReturnMsg.ok(baseService.basePage(reservationDTO));
    }

    /**
     * 根据XML中的sql语句进行查询
     *
     * @param reservationDTO
     * @return
     */
    @PostMapping(value = "/findList")
    public ReturnMsg findList(@RequestBody ReservationDTO reservationDTO) {
        return ReturnMsg.ok(baseService.findList(reservationDTO));
    }

    @Override
    protected void beforeSave(ReservationDTO entity) throws Exception {
        entity.setCreateTime(new Date());
        Long boardId = entity.getBoardId();
        BoardDTO boardDTO = boardService.getById(boardId);
        boardDTO.setStatus(3);
        boardService.updateById(boardDTO);
        super.beforeSave(entity);
    }

    @GetMapping("/all/users")
    public ReturnMsg allUsers() {
        List<BaseSelectEntity> list = new ArrayList<>();
        List<UsersDTO> dtos = usersService.list();
        for (UsersDTO dto : dtos) {
            BaseSelectEntity baseSelectEntity = new BaseSelectEntity();
            baseSelectEntity.setKey(dto.getId());
            baseSelectEntity.setValue(dto.getNickName());
            list.add(baseSelectEntity);
        }
        return ReturnMsg.ok(list);
    }

    @GetMapping("/all/board")
    public ReturnMsg allBoard() {
        List<BaseSelectEntity> list = new ArrayList<>();
        List<BoardDTO> dtos = boardService.list();
        for (BoardDTO dto : dtos) {
            BaseSelectEntity baseSelectEntity = new BaseSelectEntity();
            baseSelectEntity.setKey(dto.getId());
            baseSelectEntity.setValue(dto.getBoardName());
            list.add(baseSelectEntity);
        }
        return ReturnMsg.ok(list);
    }

}

