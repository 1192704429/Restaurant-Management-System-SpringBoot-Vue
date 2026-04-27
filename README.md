# 基于 SpringBoot + Vue 的餐饮管理系统设计与实现

> 本文围绕一个基于 Java SpringBoot 后端与 Vue + Element-UI 前端、MySQL 数据库构建的餐饮管理系统展开，详细介绍了管理员、服务员及用户三大角色的功能模块与业务流程。

## 一、项目背景

- 该餐饮管理系统适用于中大型餐厅、连锁餐饮企业，用于提升门店运营效率。
- 解决了传统餐饮管理中手工点单效率低、订单状态不透明、服务员与外卖员调度混乱、菜品管理分散等问题。
- 通过数字化手段实现菜品管理、餐桌预订、在线点餐、外卖派单及销售数据统计，降低人力成本，提升顾客体验。

## 二、功能模块介绍

- 本系统分为三个端：用户端、服务员端、管理员端。
- 各角色与所属端的对应关系如下：

| 角色 | 所属端 |
| :--- | :--- |
| 管理员 | 管理员端 |
| 服务员 | 服务员端 |
| 用户 | 用户端 |


![功能模块图](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/azhou_promotion/img/module_structure/func_module_5334a1c1b0764fc898414cf332a5d2fb.png)


## 三、技术栈说明

前端：Vue + Element-UI

后端：SpringBoot、Java

数据库与中间件：MySQL、Navicat

## 四、核心模块介绍

###### 管理员端

###### 管理员

- 功能点表格

| 功能模块 | 功能描述 |
| :--- | :--- |
| 管理员登录 | 管理员通过账号密码登录系统 |
| 菜品管理 | 对菜品进行上架、下架操作 |
| 菜品分类管理 | 管理菜品的分类信息 |
| 餐桌管理 | 管理餐厅内餐桌信息 |
| 服务员管理 | 由管理员分配服务员账号与权限 |
| 外卖员管理 | 由管理员分配外卖员账号与权限 |
| 顾客管理 | 管理用户自行注册的顾客信息 |
| 订单管理 | 查看和管理所有订单状态 |
| 预定管理 | 查看和管理用户的餐桌预订信息 |
| 评论管理 | 管理用户对菜品或服务的评论 |
| 信息统计 | 统计销售量、销售额等经营数据 |

##### 界面展示

登录页：管理员输入账号密码登录西餐厅后台

![登录页：管理员输入账号密码登录西餐厅后台](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/876d426b-6ab6-40fd-8147-46b3a6032140.jpg)

首页：展示餐厅销售相关统计信息

![首页：展示餐厅销售相关统计信息](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/406baf4d-c069-4de2-897f-5c212e79bac0.jpg)

菜品管理页：管理员管理菜品信息，可进行增删改上下架操作

![菜品管理页：管理员管理菜品信息，可进行增删改上下架操作](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/62fb93e7-d5b1-4dad-850a-6a2de54db588.jpg)

菜品分类管理：管理菜品分类，支持增删改查操作

![菜品分类管理：管理菜品分类，支持增删改查操作](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/227145ff-0a34-4cc7-8f9f-9d5d2fa460b4.jpg)

菜品管理：修改菜品牛肉清汤的相关信息

![菜品管理：修改菜品牛肉清汤的相关信息](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/3725d305-d754-4db7-81a2-de466040716e.jpg)

餐桌管理：管理员对系统内的餐桌信息进行查看管理

![餐桌管理：管理员对系统内的餐桌信息进行查看管理](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/313fe78b-d8a6-476a-85f4-d13fce3332a3.jpg)

服务员管理：展示服务员列表，支持搜索增删改操作

![服务员管理：展示服务员列表，支持搜索增删改操作](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/302e215b-5c67-4d4d-84cd-9038e3317f42.jpg)

订单管理页：管理员查看并管理在线西餐厅的订单

![订单管理页：管理员查看并管理在线西餐厅的订单](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/32bab470-0ed8-4322-8f8a-a8d70518e205.jpg)

预约管理页：查看并管理用户的餐厅预约信息

![预约管理页：查看并管理用户的餐厅预约信息](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/2e946ecb-9cb0-45dd-8f50-9510fd4995b2.jpg)

预约管理页：展示并管理用户的餐桌预约信息

![预约管理页：展示并管理用户的餐桌预约信息](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/e13c84f0-5b23-40e6-81ca-a92b49dc0f02.jpg)

评论管理页：管理用户的菜品评价，支持搜索、修改与删除

![评论管理页：管理用户的菜品评价，支持搜索、修改与删除](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/1733b4d9-23b0-430f-81f1-7a815390216d.jpg)


###### 服务员端

###### 服务员

- 功能点表格

| 功能模块 | 功能描述 |
| :--- | :--- |
| 服务员登录 | 服务员通过分配的账号登录系统 |
| 预定管理 | 查看和管理顾客的餐桌预订信息 |
| 订单管理 | 管理订单状态（已下单、待上菜、已上菜、订单完成），外卖订单可分发外卖员并跟踪配送中、配送完成等状态 |
| 评论管理 | 回复用户的评论 |

##### 界面展示

登录页：管理员输入账号密码登录西餐厅后台

![登录页：管理员输入账号密码登录西餐厅后台](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/876d426b-6ab6-40fd-8147-46b3a6032140.jpg)

首页：展示餐厅销售相关统计信息

![首页：展示餐厅销售相关统计信息](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/406baf4d-c069-4de2-897f-5c212e79bac0.jpg)

菜品管理页：管理员管理菜品信息，可进行增删改上下架操作

![菜品管理页：管理员管理菜品信息，可进行增删改上下架操作](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/62fb93e7-d5b1-4dad-850a-6a2de54db588.jpg)

菜品分类管理：管理菜品分类，支持增删改查操作

![菜品分类管理：管理菜品分类，支持增删改查操作](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/227145ff-0a34-4cc7-8f9f-9d5d2fa460b4.jpg)

菜品管理：修改菜品牛肉清汤的相关信息

![菜品管理：修改菜品牛肉清汤的相关信息](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/3725d305-d754-4db7-81a2-de466040716e.jpg)

餐桌管理：管理员对系统内的餐桌信息进行查看管理

![餐桌管理：管理员对系统内的餐桌信息进行查看管理](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/313fe78b-d8a6-476a-85f4-d13fce3332a3.jpg)

服务员管理：展示服务员列表，支持搜索增删改操作

![服务员管理：展示服务员列表，支持搜索增删改操作](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/302e215b-5c67-4d4d-84cd-9038e3317f42.jpg)

订单管理页：管理员查看并管理在线西餐厅的订单

![订单管理页：管理员查看并管理在线西餐厅的订单](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/32bab470-0ed8-4322-8f8a-a8d70518e205.jpg)

预约管理页：查看并管理用户的餐厅预约信息

![预约管理页：查看并管理用户的餐厅预约信息](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/2e946ecb-9cb0-45dd-8f50-9510fd4995b2.jpg)

预约管理页：展示并管理用户的餐桌预约信息

![预约管理页：展示并管理用户的餐桌预约信息](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/e13c84f0-5b23-40e6-81ca-a92b49dc0f02.jpg)

评论管理页：管理用户的菜品评价，支持搜索、修改与删除

![评论管理页：管理用户的菜品评价，支持搜索、修改与删除](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/1733b4d9-23b0-430f-81f1-7a815390216d.jpg)


###### 用户端

###### 用户

- 功能点表格

| 功能模块 | 功能描述 |
| :--- | :--- |
| 用户登录注册 | 用户自行注册账号并登录系统 |
| 在线预定 | 预定餐桌和用餐时间，超过预定时间30分钟自动取消预定 |
| 在线点餐 | 浏览菜品、使用关键字查询、按菜品分类查询 |
| 下单 | 支持多个菜品一起下单，类似购物车功能 |
| 外卖点单 | 选择外卖配送方式进行点单 |
| 订单评论 | 对已完成的订单进行评论 |
| 个人中心 | 查看历史订单、修改个人信息 |

##### 界面展示

注册页：填写信息，完成在线西餐厅用户账号注册

![注册页：填写信息，完成在线西餐厅用户账号注册](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/159c65a6-78a2-4d4e-8f24-8f66fdaeed2d.jpg)

登录页：用户登录静谧在线西餐厅的个人账号

![登录页：用户登录静谧在线西餐厅的个人账号](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/e0de96c3-eb1c-4975-8876-b6ef1d8d4413.jpg)

首页：展示品牌信息，推荐上新餐品供用户选购

![首页：展示品牌信息，推荐上新餐品供用户选购](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/f8a0112b-429d-468c-8f64-dcdbc85fe591.jpg)

菜品列表页：展示可点菜品，支持分类和关键字搜索查询

![菜品列表页：展示可点菜品，支持分类和关键字搜索查询](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/6cf0bd15-0898-4e8a-8a73-e1c41109756d.jpg)

菜品详情页：展示菜品信息，用户可查看发表评论

![菜品详情页：展示菜品信息，用户可查看发表评论](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/97f99695-13fc-4637-8c68-eca865ed2849.jpg)

详情页：展示菜品牛肉清汤的详细介绍与价格信息

![详情页：展示菜品牛肉清汤的详细介绍与价格信息](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/e1fe2403-f986-402d-851e-82bfd33b1ef1.jpg)

购物车：展示已选商品，调整数量后可下单结算

![购物车：展示已选商品，调整数量后可下单结算](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/61d05c55-76af-4102-85b8-de37f88d3723.jpg)

支付页：用户完成点单后在此进行支付宝支付

![支付页：用户完成点单后在此进行支付宝支付](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/c7099f44-94a6-4836-8f93-c302741b6ce0.jpg)

在线预定页：展示各餐桌状态，供用户选择预定餐桌

![在线预定页：展示各餐桌状态，供用户选择预定餐桌](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/66ba0fde-b3a6-47fa-8a07-cdd3980ab42e.jpg)

预约列表页：查看个人预约记录与预约状态

![预约列表页：查看个人预约记录与预约状态](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/f1cf701f-db38-4cda-8c7f-82e2d0f787e8.jpg)

历史订单页：查看个人历史订单，可对订单进行支付操作

![历史订单页：查看个人历史订单，可对订单进行支付操作](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/09c6a5ac-0219-4d93-8d27-997e62fbe148.jpg)

个人信息页：修改个人头像、姓名、联系方式等个人信息

![个人信息页：修改个人头像、姓名、联系方式等个人信息](https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2026-04-27/f3457d1b-da4d-4dbc-853a-4290bdfa0d88.jpg)


## 五、主要业务流程

1. 用户通过注册或登录进入用户端，选择在线预定或在线点餐/外卖点单。
2. 用户将菜品加入购物车，统一提交订单，并通过支付宝沙箱完成支付。
3. 订单生成后，服务员在服务员端查看订单，根据订单类型进行上菜或外卖派单处理。
4. 外卖员接收配送任务，更新订单状态为配送中，配送完成后更新为配送完成。
5. 用户用餐完成后，可在个人中心对订单进行评论，服务员可对评论进行回复。
6. 管理员在后台对所有订单、菜品、用户、评论进行统一管理，并查看销售统计数据。

## 六、项目拓展性

- 可拓展多门店管理功能，支持连锁餐饮模式下各门店独立运营与数据汇总。
- 可对接更多第三方支付渠道，如微信支付、银联支付，提升支付灵活性。
- 可引入智能推荐算法，基于用户历史订单推荐菜品，提升点餐转化率。
- 可接入后厨打印系统，实现订单自动打印到后厨，提升出餐效率。

## 代码说明 
本仓库为项目的 **后端核心代码部分** 主要用于展示系统的业务设计思路与后端实现方式 出于学习展示与版权保护考虑 前端实现、完整数据库脚本及部署配置未在本仓库中公开 

##  项目交流 
本项目用于学习展示 如需项目完整功能演示、答辩说明或技术交流 请前往作者 GitHub 主页查看联系方式