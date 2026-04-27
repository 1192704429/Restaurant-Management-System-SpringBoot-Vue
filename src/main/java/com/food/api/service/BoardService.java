package com.food.api.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.food.api.dto.BoardDTO;
import java.util.List;
/**
* @description: 餐桌业务层接口
* @author: xican
* @create: 2025.01.18 17:43:15
*/
public interface BoardService extends IService<BoardDTO> {

    /**
    * 默认分页方法
    * @param boardDTO
    * @return
    */
    Page<BoardDTO> basePage(BoardDTO boardDTO);


    /**
    * 根据XML中的sql语句进行查询
    * @param boardDTO
    * @return
    */
    List<BoardDTO> findList(BoardDTO boardDTO);

}
