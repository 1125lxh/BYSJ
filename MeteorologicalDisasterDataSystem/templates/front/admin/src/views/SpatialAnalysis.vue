<template>
  <div class="app-container">
    <el-row :gutter="20">
      <el-col :span="12">
        <el-card class="box-card">
          <div slot="header" class="clearfix">
            <span>各行政区预警频次分析</span>
          </div>
          <div id="areaFrequencyChart" style="width: 100%; height: 500px;"></div>
        </el-card>
      </el-col>
      <el-col :span="12">
        <el-card class="box-card">
          <div slot="header" class="clearfix">
            <span>各行政区高等级(橙色/红色)预警分析</span>
          </div>
          <div id="highLevelWarningChart" style="width: 100%; height: 500px;"></div>
        </el-card>
      </el-col>
    </el-row>
    
    <el-card class="box-card">
      <div slot="header" class="clearfix">
        <span>各行政区预警等级构成分析</span>
      </div>
      <div id="levelCompositionChart" style="width: 100%; height: 600px;"></div>
    </el-card>

    <el-card class="box-card">
      <div slot="header" class="clearfix">
        <span>各行政区平均预警时长分析</span>
      </div>
      <div id="averageDurationChart" style="width: 100%; height: 500px;"></div>
    </el-card>
  </div>
</template>

<script>
import * as echarts from 'echarts';
// 引入 royal 主题
import 'echarts/theme/royal.js';

export default {
  name: "SpatialAnalysis",
  data() {
    return {
      areaFrequencyChart: null,
      highLevelWarningChart: null,
      levelCompositionChart: null,
      averageDurationChart: null,
    };
  },
  mounted() {
    this.initAreaFrequencyChart();
    this.initHighLevelWarningChart();
    this.initLevelCompositionChart();
    this.initAverageDurationChart();
  },
  beforeDestroy() {
    // 销毁图表实例
    if (this.areaFrequencyChart) this.areaFrequencyChart.dispose();
    if (this.highLevelWarningChart) this.highLevelWarningChart.dispose();
    if (this.levelCompositionChart) this.levelCompositionChart.dispose();
    if (this.averageDurationChart) this.averageDurationChart.dispose();
  },
  methods: {
    // 统一地区名称处理
    normalizeAreaName(name) {
      if (!name) return null;
      name = name.trim().replace(/^我市/, '').replace(/^现对我市/, '');

      const areaMap = {
        '龙岗': '龙岗区', '宝安': '宝安区', '福田': '福田区', '南山': '南山区', '罗湖': '罗湖区',
        '盐田': '盐田区', '龙华': '龙华区', '坪山': '坪山区', '光明': '光明区',
        '大鹏': '大鹏新区', '深汕': '深汕合作区', '全市': '全市',
      };
      
      for (const key in areaMap) {
        if (name.includes(key)) {
          return areaMap[key];
        }
      }
      return null; // 过滤掉无法匹配的或复杂的区域描述
    },

    // 通用请求方法
    async fetchDataWithRetry(url, retries = 3, delay = 1000) {
      for (let i = 0; i < retries; i++) {
        try {
          const response = await this.$http.get(url);
          if (response.data.code === 0) {
            return response.data.data;
          } else {
            throw new Error(response.data.msg || '获取数据失败');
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

    // 2.1 各行政区预警频次分析 - 条形图
    async initAreaFrequencyChart() {
      this.areaFrequencyChart = echarts.init(document.getElementById('areaFrequencyChart'), 'royal');
      this.areaFrequencyChart.setOption({
        tooltip: { trigger: 'axis', axisPointer: { type: 'shadow' }, backgroundColor: '#fff', textStyle: { color: '#000' } },
        grid: { left: '3%', right: '10%', bottom: '8%', containLabel: true },
        xAxis: { type: 'value', boundaryGap: [0, 0.01] },
        yAxis: { type: 'category', data: [] },
        series: [{ name: '频次', type: 'bar', data: [] }],
        dataZoom: [{ type: 'inside', yAxisIndex: 0 }, { type: 'slider', yAxisIndex: 0 }],
        toolbox: { feature: { saveAsImage: {} } },
        backgroundColor: '#FFFFFF',
      });

      const data = await this.fetchDataWithRetry('/analysis/spatial/area_frequency');
      if (data) {
        const aggregatedData = data.reduce((acc, item) => {
          const area = this.normalizeAreaName(item.area);
          if (area) {
            acc[area] = (acc[area] || 0) + item.warning_count;
          }
          return acc;
        }, {});

        const chartData = Object.entries(aggregatedData)
          .map(([area, count]) => ({ area, warning_count: count }))
          .sort((a, b) => a.warning_count - b.warning_count);

        this.areaFrequencyChart.setOption({
          yAxis: { data: chartData.map(item => item.area) },
          series: [{ data: chartData.map(item => item.warning_count) }]
        });
      }
    },

    // 2.2 各行政区高等级预警分析 - 柱状图
    async initHighLevelWarningChart() {
      this.highLevelWarningChart = echarts.init(document.getElementById('highLevelWarningChart'), 'royal');
      this.highLevelWarningChart.setOption({
        tooltip: { trigger: 'axis', axisPointer: { type: 'shadow' }, backgroundColor: '#fff', textStyle: { color: '#000' } },
        grid: { left: '3%', right: '8%', bottom: '8%', containLabel: true },
        xAxis: { type: 'category', data: [], axisLabel: { interval: 0, rotate: 30 } },
        yAxis: { type: 'value' },
        series: [{ name: '高等级预警次数', type: 'bar', data: [] }],
        dataZoom: [{ type: 'inside', xAxisIndex: 0 }, { type: 'slider', xAxisIndex: 0 }],
        toolbox: { feature: { saveAsImage: {} } },
        backgroundColor: '#FFFFFF',
      });

      const data = await this.fetchDataWithRetry('/analysis/spatial/high_level_warning_by_area');
      if (data) {
        const aggregatedData = data.reduce((acc, item) => {
          const area = this.normalizeAreaName(item.area);
          if (area) {
            acc[area] = (acc[area] || 0) + item.high_level_warning_count;
          }
          return acc;
        }, {});

        const chartData = Object.entries(aggregatedData)
          .map(([area, count]) => ({ area, high_level_warning_count: count }))
          .sort((a,b) => b.high_level_warning_count - a.high_level_warning_count);
          
        this.highLevelWarningChart.setOption({
          xAxis: { data: chartData.map(item => item.area) },
          series: [{ data: chartData.map(item => item.high_level_warning_count) }]
        });
      }
    },

    // 2.3 各行政区预警等级构成分析 - 堆叠条形图
    async initLevelCompositionChart() {
      this.levelCompositionChart = echarts.init(document.getElementById('levelCompositionChart'), 'royal');
      this.levelCompositionChart.setOption({
        tooltip: { trigger: 'axis', axisPointer: { type: 'shadow' }, backgroundColor: '#fff', textStyle: { color: '#000' } },
        legend: { top: 'bottom' },
        grid: { left: '3%', right: '4%', bottom: '10%', containLabel: true },
        xAxis: { type: 'value' },
        yAxis: { type: 'category', data: [] },
        series: [],
        dataZoom: [{ type: 'inside', yAxisIndex: 0 }, { type: 'slider', yAxisIndex: 0 }],
        toolbox: { feature: { saveAsImage: {} } },
        backgroundColor: '#FFFFFF',
      });
      
      const data = await this.fetchDataWithRetry('/analysis/spatial/level_composition_by_area');
      if (data) {
        const aggregatedData = data.reduce((acc, item) => {
          const area = this.normalizeAreaName(item.area);
          const level = item.warning_level;
          if (area && level) {
            if (!acc[area]) {
              acc[area] = {};
            }
            acc[area][level] = (acc[area][level] || 0) + item.count;
          }
          return acc;
        }, {});

        const areas = Object.keys(aggregatedData).sort((a, b) => {
            const totalA = Object.values(aggregatedData[a]).reduce((sum, count) => sum + count, 0);
            const totalB = Object.values(aggregatedData[b]).reduce((sum, count) => sum + count, 0);
            return totalB - totalA;
        });

        const levels = [...new Set(data.map(item => item.warning_level))];
        const levelColorMap = { '黄色': '#FFC300', '橙色': '#FF5733', '红色': '#C70039', '未知': '#909399' };

        const series = levels.map(level => ({
          name: level,
          type: 'bar',
          stack: 'total',
          itemStyle: { color: levelColorMap[level] },
          label: { show: true, formatter: (params) => params.value > 0 ? params.value : '' },
          emphasis: { focus: 'series' },
          data: areas.map(area => aggregatedData[area][level] || 0)
        }));

        this.levelCompositionChart.setOption({
          legend: { data: levels },
          yAxis: { data: areas },
          series: series
        });
      }
    },
    
    // 2.4 各行政区平均预警时长分析 - 象形柱图
    async initAverageDurationChart() {
        this.averageDurationChart = echarts.init(document.getElementById('averageDurationChart'), 'royal');
        this.averageDurationChart.setOption({
            tooltip: { trigger: 'axis', axisPointer: { type: 'shadow' }, backgroundColor: '#fff', textStyle: { color: '#000' } },
            grid: { left: '3%', right: '4%', bottom: '3%', containLabel: true },
            xAxis: { type: 'category', data: [], axisLabel: { interval: 0, rotate: 30 } },
            yAxis: { type: 'value', name: '小时' },
            series: [{
                name: '平均时长',
                type: 'pictorialBar',
                barCategoryGap: '20%',
                symbol: 'path://M0,10 L10,10 C5,-5 5,25 10,10 L20,10',
                data: []
            }],
            dataZoom: [{ type: 'inside', xAxisIndex: 0 }, { type: 'slider', xAxisIndex: 0 }],
            toolbox: { feature: { saveAsImage: {} } },
            backgroundColor: '#FFFFFF',
        });

        const [durationData, frequencyData] = await Promise.all([
            this.fetchDataWithRetry('/analysis/spatial/average_duration_by_area'),
            this.fetchDataWithRetry('/analysis/spatial/area_frequency')
        ]);
        
        if (durationData && frequencyData) {
            const frequencyMap = frequencyData.reduce((acc, item) => {
                acc[item.area] = item.warning_count;
                return acc;
            }, {});

            const aggregatedData = durationData.reduce((acc, item) => {
                const area = this.normalizeAreaName(item.area);
                const count = frequencyMap[item.area] || 0;
                if (area && count > 0) {
                    if (!acc[area]) {
                        acc[area] = { weightedSum: 0, totalCount: 0 };
                    }
                    acc[area].weightedSum += item.average_duration_hours * count;
                    acc[area].totalCount += count;
                }
                return acc;
            }, {});

            const chartData = Object.entries(aggregatedData)
                .map(([area, { weightedSum, totalCount }]) => ({
                    area,
                    average_duration_hours: totalCount > 0 ? weightedSum / totalCount : 0
                }))
                .sort((a, b) => b.average_duration_hours - a.average_duration_hours);

            this.averageDurationChart.setOption({
                xAxis: { data: chartData.map(item => item.area) },
                series: [{ data: chartData.map(item => parseFloat(item.average_duration_hours.toFixed(2))) }]
            });
        }
    }
  }
};
</script>

<style scoped>
.box-card {
  margin-top: 20px;
}
</style> 