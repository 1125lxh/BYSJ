const menu = {
  list() {
    return [
      {
        backMenu: [
          {
            child: [
              {
                allButtons: ["新增", "查看", "修改", "删除"],
                appFrontIcon: "cuIcon-album",
                buttons: ["新增", "查看", "修改", "删除"],
                menu: "用户管理",
                menuJump: "列表",
                tableName: "yonghu",
              },
            ],
            menu: "用户管理",
          },
          {
            child: [
              {
                allButtons: ["新增", "查看", "修改", "删除"],
                appFrontIcon: "cuIcon-similar",
                buttons: ["新增", "查看", "修改", "删除"],
                menu: "气象地质灾害信息管理",
                menuJump: "列表",
                tableName: "meteorologicaldisaster",
              },
            ],
            menu: "气象地质灾害信息管理",
          },
          {
            child: [
              {
                allButtons: ["查看"],
                appFrontIcon: "cuIcon-similar",
                buttons: ["查看"],
                menu: "关联对比分析",
                menuJump: "列表",
                tableName: "correlationanalysis",
              },
            ],
            menu: "关联关系挖掘分析",
          },
          {
            child: [
              {
                allButtons: ["查看"],
                appFrontIcon: "cuIcon-list",
                buttons: ["查看"],
                menu: "事件特征分析",
                menuJump: "列表",
                tableName: "eventcharanalysis",
              },
            ],
            menu: "灾害事件特征分析",
          },
          {
            child: [
              {
                allButtons: ["查看"],
                appFrontIcon: "cuIcon-location",
                buttons: ["查看"],
                menu: "空间分布分析",
                menuJump: "列表",
                tableName: "spatialanalysis",
              },
            ],
            menu: "预警空间分布分析",
          },
          {
            child: [
              {
                allButtons: ["查看"],
                appFrontIcon: "cuIcon-time",
                buttons: ["查看"],
                menu: "时间规律分析",
                menuJump: "列表",
                tableName: "temporalanalysis",
              },
            ],
            menu: "预警时间规律分析",
          },
          {
            child: [
              {
                allButtons: ["查看"],
                appFrontIcon: "cuIcon-file",
                buttons: ["查看"],
                menu: "文本挖掘分析",
                menuJump: "列表",
                tableName: "textmininganalysis",
              },
            ],
            menu: "预警文本挖掘分析",
          },          {
            child: [
              {
                allButtons: ["查看", "修改"],
                appFrontIcon: "cuIcon-shop",
                buttons: ["查看", "修改"],
                menu: "系统公告",
                tableName: "systemnotice",
              },
              {
                allButtons: ["查看", "修改"],
                appFrontIcon: "cuIcon-present",
                buttons: ["查看", "修改"],
                menu: "系统简介",
                tableName: "systemintro",
              },
            ],
            menu: "系统管理",
          },
        ],
        frontMenu: [],
        hasBackLogin: "是",
        hasBackRegister: "否",
        hasFrontLogin: "否",
        hasFrontRegister: "否",
        roleName: "管理员",
        tableName: "users",
      },
      {
        backMenu: [
          {
            child: [
              {
                allButtons: ["新增", "查看", "修改", "删除"],
                appFrontIcon: "cuIcon-similar",
                buttons: [ "查看"],
                menu: "气象地质灾害信息",
                menuJump: "列表",
                tableName: "meteorologicaldisaster",
              },
            ],
            menu: "气象地质灾害信息管理",
          },
          {
            child: [
              {
                allButtons: ["查看"],
                appFrontIcon: "cuIcon-similar",
                buttons: ["查看"],
                menu: "关联对比分析",
                menuJump: "列表",
                tableName: "correlationanalysis",
              },
            ],
            menu: "关联关系挖掘分析",
          },
          {
            child: [
              {
                allButtons: ["查看"],
                appFrontIcon: "cuIcon-list",
                buttons: ["查看"],
                menu: "事件特征分析",
                menuJump: "列表",
                tableName: "eventcharanalysis",
              },
            ],
            menu: "灾害事件特征分析",
          },
          {
            child: [
              {
                allButtons: ["查看"],
                appFrontIcon: "cuIcon-location",
                buttons: ["查看"],
                menu: "空间分布分析",
                menuJump: "列表",
                tableName: "spatialanalysis",
              },
            ],
            menu: "预警空间分布分析",
          },
          {
            child: [
              {
                allButtons: ["查看"],
                appFrontIcon: "cuIcon-time",
                buttons: ["查看"],
                menu: "时间规律分析",
                menuJump: "列表",
                tableName: "temporalanalysis",
              },
            ],
            menu: "预警时间规律分析",
          },
          {
            child: [
              {
                allButtons: ["查看"],
                appFrontIcon: "cuIcon-file",
                buttons: ["查看"],
                menu: "文本挖掘分析",
                menuJump: "列表",
                tableName: "textmininganalysis",
              },
            ],
            menu: "预警文本挖掘分析",
          },  {
            child: [
              {
                allButtons: ["查看", "修改"],
                appFrontIcon: "cuIcon-shop",
                buttons: ["查看"],
                menu: "系统公告",
                tableName: "systemnotice",
              },
              {
                allButtons: ["查看", "修改"],
                appFrontIcon: "cuIcon-present",
                buttons: ["查看"],
                menu: "系统简介",
                tableName: "systemintro",
              },
            ],
            menu: "系统介绍",
          },
        ],
        frontMenu: [],
        hasBackLogin: "是",
        hasBackRegister: "是",
        hasFrontLogin: "否",
        hasFrontRegister: "否",
        roleName: "用户",
        tableName: "yonghu",
      },
    ];
  },
};
export default menu;
