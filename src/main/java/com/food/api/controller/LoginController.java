package com.food.api.controller;

import cn.hutool.core.lang.UUID;
import cn.hutool.core.util.StrUtil;
import com.alibaba.fastjson.JSON;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.food.api.common.ReturnMsg;
import com.food.api.dto.AdminsDTO;
import com.food.api.dto.DriverDTO;
import com.food.api.dto.WaiterDTO;
import com.food.api.service.AdminsService;
import com.food.api.service.DriverService;
import com.food.api.service.WaiterService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * @description: 后台管理登录控制器
 * @author: xican
 * @Create: 2025.01.18 17:43:15
 */
@RestController
@RequestMapping("/manage/login")
public class LoginController {

    static Map<String, String> userInfoMap = new HashMap<>();

    @Autowired
    private AdminsService adminsService;

    @Autowired
    private WaiterService waiterService;

    @Autowired
    private DriverService driverService;

    @PostMapping
    public ReturnMsg manageLogin(@RequestBody Map<String, String> param) {
        if (StrUtil.isEmpty(param.get("type"))) {
            return ReturnMsg.error("请选择角色!");
        }
        if (StrUtil.isEmpty(param.get("username")) || StrUtil.isEmpty(param.get("password"))) {
            return ReturnMsg.error("用户名或密码错误!");
        }
        Integer type = Integer.parseInt(param.get("type"));

        Map<String, Object> map = new HashMap<>();


        if (type == 1) {
            // 管理员
            AdminsDTO adminsDTO = new AdminsDTO();
            adminsDTO.setUserName(param.get("username"));
            adminsDTO.setPassWord(param.get("password"));
            QueryWrapper<AdminsDTO> adminsDTOQueryWrapper = new QueryWrapper<>(adminsDTO);
            adminsDTOQueryWrapper.last("limit 1");
            AdminsDTO adminDTOS = adminsService.getOne(adminsDTOQueryWrapper);
            if (adminDTOS == null) return ReturnMsg.error("用户名或密码错误!");
            map.put("avatar", StrUtil.isNotBlank(adminDTOS.getHeadImg()) ? adminDTOS.getHeadImg() : "https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif");
            map.put("introduction", adminDTOS.getNickName() + ",你好!");
            map.put("name", adminDTOS.getNickName());
            map.put("id", adminDTOS.getId());

        }
        if (type == 2) {
            // 服务员
            LambdaQueryWrapper<WaiterDTO> queryWrapper = new LambdaQueryWrapper<>();
            queryWrapper.eq(WaiterDTO::getWaiterAccount, param.get("username")).eq(WaiterDTO::getWaiterPassword, param.get("password")).last("limit 1");
            WaiterDTO user = waiterService.getOne(queryWrapper);
            if (user == null) return ReturnMsg.error("用户名或密码错误!");
            map.put("avatar", StrUtil.isNotBlank(user.getWaiterImg()) ? user.getWaiterImg() : "https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif");
            map.put("introduction", user.getWaiterName() + ",你好!");
            map.put("name", user.getWaiterName());
            map.put("id", user.getId());
        }
        if (type == 3) {
            // 外卖小哥
            LambdaQueryWrapper<DriverDTO> queryWrapper = new LambdaQueryWrapper<>();
            queryWrapper.eq(DriverDTO::getDriverAccount, param.get("username")).eq(DriverDTO::getDriverPassword, param.get("password")).last("limit 1");
            DriverDTO user = driverService.getOne(queryWrapper);
            if (user == null) return ReturnMsg.error("用户名或密码错误!");
            map.put("avatar", StrUtil.isNotBlank(user.getDriverImg()) ? user.getDriverImg() : "https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif");
            map.put("introduction", user.getDriverName() + ",你好!");
            map.put("name", user.getDriverName());
            map.put("id", user.getId());
        }
        map.put("roles", Arrays.asList("admin"));
        Map<String, String> returnMap = new HashMap<>();
        String uuid = UUID.randomUUID().toString();
        returnMap.put("token", uuid);
        userInfoMap.put(uuid, JSON.toJSONString(map));
        return ReturnMsg.ok(returnMap);
    }

    @GetMapping
    public ReturnMsg getUserInfo(@RequestParam("token") String token) {
        if (!userInfoMap.containsKey(token)) return ReturnMsg.error(401, "尚未登录,请重新登录!");
        return ReturnMsg.ok(JSON.parse(userInfoMap.get(token)));
    }

    @GetMapping("/logout")
    public ReturnMsg logout(@RequestParam("token") String token) {
        userInfoMap.remove(token);
        return ReturnMsg.ok();
    }

}
