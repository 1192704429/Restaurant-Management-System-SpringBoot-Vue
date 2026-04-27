package com.food.api.service.impl;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.food.api.dao.BoardDao;
import com.food.api.dto.BoardDTO;
import com.food.api.service.BoardService;
import org.springframework.stereotype.Service;

import java.util.List;

/**
* @description: 餐桌业务层实现类
* @author: xican
* @create: 2025.01.18 17:43:15
*/
@Service("boardService")
public class BoardServiceImpl extends ServiceImpl<BoardDao, BoardDTO> implements BoardService {

    @Override
    public Page<BoardDTO> basePage(BoardDTO boardDTO) {
        if (null != boardDTO.getCurrent() && null != boardDTO.getPageSize())
            boardDTO.setCurrent((boardDTO.getCurrent() - 1) * boardDTO.getPageSize());
        List<BoardDTO> list = this.baseMapper.findList(boardDTO);
        int count = this.baseMapper.findPageCount(boardDTO);
        Page<BoardDTO> page = new Page<>();
        page.setTotal(count);
        page.setRecords(list);
        return page;
    }

    @Override
    public List<BoardDTO> findList(BoardDTO boardDTO) {
        return this.baseMapper.findList(boardDTO);
    }

}
