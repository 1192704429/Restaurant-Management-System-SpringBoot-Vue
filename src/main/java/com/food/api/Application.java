package com.food.api;

import cn.hutool.core.collection.CollectionUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.food.api.dto.BoardDTO;
import com.food.api.dto.ReservationDTO;
import com.food.api.service.BoardService;
import com.food.api.service.ReservationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.mybatis.spring.annotation.MapperScan;
import org.springframework.scheduling.annotation.EnableScheduling;
import org.springframework.scheduling.annotation.Scheduled;

import java.util.Date;
import java.util.List;

/**
 * @description: 主启动类
 * @author: xican
 * @create: 2025.01.18 17:43:15
 */
@MapperScan("com.food.api.dao")
@SpringBootApplication
@EnableScheduling
public class Application {

    @Autowired
    private BoardService boardService;

    @Autowired
    private ReservationService reservationService;

    public static void main(String[] args) {
        SpringApplication.run(Application.class, args);
    }


    /**
     * 30分钟预约自动取消
     */
    @Scheduled(cron = "0 0/1 * * * ?")
    public void sayHello() {
        LambdaQueryWrapper<ReservationDTO> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(ReservationDTO::getStatus, 0);
        List<ReservationDTO> reservationDTOS = reservationService.list(queryWrapper);
        if (CollectionUtil.isNotEmpty(reservationDTOS)) {
            for (ReservationDTO reservationDTO : reservationDTOS) {
                Date subTime = reservationDTO.getSubTime();
                Date nowData = new Date();
                // 计算两个时间的差值（以毫秒为单位）
                long differenceInMillis = nowData.getTime() - subTime.getTime();
                // 将差值转换为分钟
                long differenceInMinutes = differenceInMillis / (1000 * 60);
                // 判断是否超过30分钟
                if (differenceInMinutes > 30) {
                    Long boardId = reservationDTO.getBoardId();
                    BoardDTO boardDTO = new BoardDTO();
                    boardDTO.setStatus(1);
                    boardDTO.setId(boardId);
                    boardService.updateById(boardDTO);
                    reservationDTO.setStatus(2);
                    reservationService.updateById(reservationDTO);
                }
            }
        }
    }

}
