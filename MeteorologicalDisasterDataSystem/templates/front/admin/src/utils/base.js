const base = {
    get() {
        return {
            url : "http://127.0.0.1:8080/MeteorologicalDisasterDataSystem/",
            name: "MeteorologicalDisasterDataSystem",
            // 退出到首页链接
            indexUrl: ''
        };
    },
    getProjectName(){
        return {
            projectName: "基于大数据的气象地质灾害数据可视化分析系统"
        } 
    }
}
export default base
