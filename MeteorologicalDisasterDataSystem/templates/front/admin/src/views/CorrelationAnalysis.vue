<template>
  <div class="app-container">
    <!-- 预警等级与月份关联 -->
    <el-card class="box-card">
      <div slot="header" class="clearfix">
        <span>预警等级与月份关联热力图</span>
      </div>
      <div id="levelMonthChart" style="width: 100%; height: 400px;"></div>
    </el-card>

    <!-- 历年高发灾害区域演变 -->
    <el-card class="box-card" style="margin-top: 20px;">
      <div slot="header" class="clearfix">
        <span>历年高发灾害区域演变</span>
      </div>
      <div id="hotspotAreaChart" style="width: 100%; height: 500px;"></div>
    </el-card>

    <!-- 预警发布时段与等级关联 -->
    <el-card class="box-card" style="margin-top: 20px;">
      <div slot="header" class="clearfix">
        <span>预警发布时段与等级关联分析</span>
      </div>
      <div id="timeLevelChart" style="width: 100%; height: 400px;"></div>
    </el-card>
  </div>
</template>

<script>
import * as echarts from 'echarts';
// 引入 royal 主题
import 'echarts/theme/royal.js';

export default {
  name: "CorrelationAnalysis",
  data() {
    return {
      levelMonthChart: null,
      hotspotAreaChart: null,
      timeLevelChart: null,
    };
  },
  mounted() {
    this.initLevelMonthChart();
    this.initHotspotAreaChart();
    this.initTimeLevelChart();
  },
  beforeDestroy() {
    // 销毁图表实例，释放资源
    if (this.levelMonthChart) {
      this.levelMonthChart.dispose();
    }
    if (this.hotspotAreaChart) {
      this.hotspotAreaChart.dispose();
    }
    if (this.timeLevelChart) {
      this.timeLevelChart.dispose();
    }
  },
  methods: {
    // 封装的通用请求方法，包含重试机制
    async fetchDataWithRetry(url, retries = 3, delay = 1000) {
      for (let i = 0; i < retries; i++) {
        try {
          const response = await this.$http.get(url);
          if (response.data.code === 0) {
            return response.data.data;
          } else {
            throw new Error(response.data.msg || 'Error fetching data');
          }
        } catch (error) {
          if (i === retries - 1) {
            this.$message.error(`请求失败: ${error.message}`);
            throw error;
          }
          await new Promise(resolve => setTimeout(resolve, delay));
        }
      }
    },

    /**
     * 5.1 预警等级与月份关联热力图
     */
    async initLevelMonthChart() {
      this.levelMonthChart = echarts.init(document.getElementById('levelMonthChart'), 'royal');
      this.levelMonthChart.setOption({
        tooltip: { trigger: 'item', backgroundColor: '#fff', textStyle: { color: '#000' } },
        grid: { height: '50%', top: '10%' },
        xAxis: { type: 'category', data: Array.from({ length: 12 }, (_, i) => `${i + 1}月`), splitArea: { show: true } },
        yAxis: { type: 'category', data: ['黄色', '橙色', '红色'], splitArea: { show: true } },
        visualMap: { min: 0, max: 200, calculable: true, orient: 'horizontal', left: 'center', bottom: '15%', textStyle: { color: '#333' } },
        series: [{ name: '预警数量', type: 'heatmap', data: [], label: { show: true }, emphasis: { itemStyle: { shadowBlur: 10, shadowColor: 'rgba(0, 0, 0, 0.5)' } } }],
        toolbox: { feature: { saveAsImage: {} } },
        backgroundColor: '#FFFFFF',
      });

      const data = await this.fetchDataWithRetry('/analysis/correlation/level_month_correlation');
      if (data) {
        // 创建一个包含12个月的完整数据结构，以防后端数据缺失
        const fullData = Array.from({ length: 12 }, (_, i) => ({
            month: i + 1,
            yellow_warning_count: 0,
            orange_warning_count: 0,
            red_warning_count: 0,
        }));

        // 用API返回的实际数据填充
        data.forEach(item => {
            if (item.month >= 1 && item.month <= 12) {
                fullData[item.month - 1] = { ...fullData[item.month - 1], ...item };
            }
        });
        
        const heatmapData = [];
        const levels = { 'yellow_warning_count': 0, 'orange_warning_count': 1, 'red_warning_count': 2 };
        const allValues = [];
        fullData.forEach(item => {
          heatmapData.push([item.month - 1, levels['yellow_warning_count'], item.yellow_warning_count]);
          heatmapData.push([item.month - 1, levels['orange_warning_count'], item.orange_warning_count]);
          heatmapData.push([item.month - 1, levels['red_warning_count'], item.red_warning_count]);
          allValues.push(item.yellow_warning_count, item.orange_warning_count, item.red_warning_count);
        });
        
        this.levelMonthChart.setOption({
          visualMap: {
            // 动态设置最大值，并向上取整，留一些冗余
            max: Math.ceil(Math.max(...allValues) * 1.1) || 10
          },
          series: [{ data: heatmapData.map(item => [item[0], item[1], item[2] || 0]) }]
        });
      }
    },

    /**
     * 5.2 历年高发灾害区域演变分析
     */
    async initHotspotAreaChart() {
      this.hotspotAreaChart = echarts.init(document.getElementById('hotspotAreaChart'), 'royal');
      this.hotspotAreaChart.setOption({
         baseOption: {
            timeline: { axisType: 'category', autoPlay: true, playInterval: 2000, },
            tooltip: { trigger: 'axis', axisPointer: { type: 'shadow' }, backgroundColor: '#fff', textStyle: { color: '#000' } },
            grid: { left: '3%', right: '12%', bottom: '10%', containLabel: true },
            xAxis: { type: 'value', name: '预警次数' },
            yAxis: { type: 'category' },
            series: [{ type: 'bar', label: { show: true, position: 'right' } }],
            toolbox: { feature: { saveAsImage: {} } },
            backgroundColor: '#FFFFFF',
        },
        options: []
      });
      
      const data = await this.fetchDataWithRetry('/analysis/correlation/hotspot_area_evolution');
      if(data){
          // 地区名称规范化处理
          const cleanedData = data.map(item => ({
            ...item,
            area: item.area.replace(/^我市/, '').replace(/全市陆地|全市陆域/, '全市')
          }));

          const years = [...new Set(cleanedData.map(item => item.year))].sort();
          const timelineOptions = [];
          
          for(const year of years){
              const yearData = cleanedData.filter(item => item.year === year).sort((a,b) => b.count - a.count);
              timelineOptions.push({
                  yAxis: {
                      data: yearData.map(item => item.area).reverse()
                  },
                  series: [{
                      data: yearData.map(item => item.count).reverse()
                  }]
              });
          }
          
          this.hotspotAreaChart.setOption({
              baseOption: {
                  timeline: { data: years }
              },
              options: timelineOptions
          });
      }
    },

    /**
     * 5.3 预警发布时段与等级关联分析
     */
    async initTimeLevelChart() {
      this.timeLevelChart = echarts.init(document.getElementById('timeLevelChart'), 'royal');
      this.timeLevelChart.setOption({
        tooltip: { trigger: 'axis', axisPointer: { type: 'shadow' }, backgroundColor: '#fff', textStyle: { color: '#000' } },
        legend: { data: ['黄色预警', '橙色预警', '红色预警'], top: 30 },
        grid: { left: '3%', right: '4%', bottom: '3%', containLabel: true },
        xAxis: { type: 'category', data: Array.from({ length: 24 }, (_, i) => `${i}:00`) },
        yAxis: { type: 'value', name: '预警次数' },
        series: [
          { name: '黄色预警', type: 'bar', stack: 'total', label: { show: false }, emphasis: { focus: 'series' }, data: [], itemStyle: { color: '#FFC300' } },
          { name: '橙色预警', type: 'bar', stack: 'total', label: { show: false }, emphasis: { focus: 'series' }, data: [], itemStyle: { color: '#FF5733' } },
          { name: '红色预警', type: 'bar', stack: 'total', label: { show: false }, emphasis: { focus: 'series' }, data: [], itemStyle: { color: '#C70039' } },
        ],
        dataZoom: [{ type: 'inside' }, { type: 'slider', show: true, start: 0, end: 100 }],
        toolbox: { feature: { magicType: { type: ['line', 'bar', 'stack'] }, restore: {}, saveAsImage: {} } },
        backgroundColor: '#FFFFFF',
      });

      const data = await this.fetchDataWithRetry('/analysis/correlation/time_level_correlation');
      if(data) {
        const yellowData = new Array(24).fill(0);
        const orangeData = new Array(24).fill(0);
        const redData = new Array(24).fill(0);

        data.forEach(item => {
          yellowData[item.hour] = item.yellow_warning_count;
          orangeData[item.hour] = item.orange_warning_count;
          redData[item.hour] = item.red_warning_count;
        });

        this.timeLevelChart.setOption({
          series: [
            { data: yellowData },
            { data: orangeData },
            { data: redData },
          ]
        });
      }
    },
  },
};
</script>

<style scoped>
.box-card {
  margin-bottom: 20px;
}
</style> 