<template>
  <div class="app-container">
    <el-row :gutter="20">
      <!-- 不同预警等级分布 -->
      <el-col :span="12">
        <el-card class="box-card">
          <div slot="header" class="clearfix">
            <span>不同预警等级分布</span>
          </div>
          <div id="levelDistributionChart" style="width: 100%; height: 400px;"></div>
        </el-card>
      </el-col>
      
      <!-- 预警发布与取消状态 -->
      <el-col :span="12">
        <el-card class="box-card">
          <div slot="header" class="clearfix">
            <span>预警发布与取消状态</span>
          </div>
          <div id="eventTypeChart" style="width: 100%; height: 400px;"></div>
        </el-card>
      </el-col>
    </el-row>

    <!-- 不同等级预警的平均持续时长 -->
    <el-card class="box-card" style="margin-top: 20px;">
      <div slot="header" class="clearfix">
        <span>不同等级预警的平均持续时长</span>
      </div>
      <div id="durationByLevelChart" style="width: 100%; height: 400px;"></div>
    </el-card>
  </div>
</template>

<script>
import * as echarts from 'echarts';
// 引入 royal 主题
import 'echarts/theme/royal.js';

export default {
  name: "EventCharAnalysis",
  data() {
    return {
      levelDistributionChart: null,
      durationByLevelChart: null,
      eventTypeChart: null,
    };
  },
  mounted() {
    this.initLevelDistributionChart();
    this.initDurationByLevelChart();
    this.initEventTypeChart();
  },
  beforeDestroy() {
    // 销毁图表实例
    if (this.levelDistributionChart) this.levelDistributionChart.dispose();
    if (this.durationByLevelChart) this.durationByLevelChart.dispose();
    if (this.eventTypeChart) this.eventTypeChart.dispose();
  },
  methods: {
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

    /**
     * 3.1 不同预警等级分布统计 - 南丁格尔玫瑰图
     */
    async initLevelDistributionChart() {
      this.levelDistributionChart = echarts.init(document.getElementById('levelDistributionChart'), 'royal');
      this.levelDistributionChart.setOption({
        tooltip: { trigger: 'item', formatter: '{a} <br/>{b} : {c} ({d}%)', backgroundColor: '#fff', textStyle: { color: '#000' } },
        legend: { orient: 'vertical', left: 'left' },
        series: [{
          name: '预警等级',
          type: 'pie',
          radius: [50, 150],
          center: ['50%', '50%'],
          roseType: 'area',
          itemStyle: { borderRadius: 8 },
          label: { show: true, formatter: '{b}: {d}%' },
          data: []
        }],
        toolbox: { feature: { saveAsImage: {} } },
        backgroundColor: '#FFFFFF',
      });

      const data = await this.fetchDataWithRetry('/analysis/eventchar/level_distribution');
      if (data) {
        const levelColorMap = {
          '黄色': '#FFC300',
          '橙色': '#FF5733',
          '红色': '#C70039',
          '未知': '#909399'
        };
        const chartData = data.map(item => ({
          name: item.warning_level,
          value: item.count,
          itemStyle: {
            color: levelColorMap[item.warning_level] || '#ccc'
          }
        }));
        this.levelDistributionChart.setOption({
          series: [{ data: chartData }]
        });
      }
    },

    /**
     * 3.2 不同等级预警的平均持续时长 - 条形图
     */
    async initDurationByLevelChart() {
      this.durationByLevelChart = echarts.init(document.getElementById('durationByLevelChart'), 'royal');
      this.durationByLevelChart.setOption({
        tooltip: { trigger: 'axis', axisPointer: { type: 'shadow' }, formatter: '{b}: {c}小时', backgroundColor: '#fff', textStyle: { color: '#000' } },
        grid: { left: '3%', right: '8%', bottom: '3%', containLabel: true },
        xAxis: { type: 'value', name: '平均时长(小时)', boundaryGap: [0, 0.01] },
        yAxis: { type: 'category', data: [] },
        series: [{
          name: '平均时长',
          type: 'bar',
          label: { show: true, position: 'right', formatter: (params) => `${params.value.toFixed(2)} 小时` },
          data: []
        }],
        toolbox: { feature: { saveAsImage: {} } },
        dataZoom: [{ type: 'inside', yAxisIndex: 0 }, { type: 'slider', yAxisIndex: 0 }],
        backgroundColor: '#FFFFFF',
      });

      const data = await this.fetchDataWithRetry('/analysis/eventchar/duration_by_level');
      if (data) {
        const levelColorMap = {
          '黄色': '#FFC300',
          '橙色': '#FF5733',
          '红色': '#C70039',
          '未知': '#909399'
        };
        const sortedData = data.sort((a, b) => a.average_duration_hours - b.average_duration_hours);
        this.durationByLevelChart.setOption({
          yAxis: { data: sortedData.map(item => item.warning_level) },
          series: [{ 
            data: sortedData.map(item => ({
              value: parseFloat(item.average_duration_hours.toFixed(2)),
              itemStyle: {
                color: levelColorMap[item.warning_level] || '#ccc'
              }
            }))
          }]
        });
      }
    },

    /**
     * 3.3 预警发布与取消状态分析 - 环形图
     */
    async initEventTypeChart() {
      this.eventTypeChart = echarts.init(document.getElementById('eventTypeChart'), 'royal');
      this.eventTypeChart.setOption({
        tooltip: { trigger: 'item', formatter: '{a} <br/>{b}: {c} ({d}%)', backgroundColor: '#fff', textStyle: { color: '#000' } },
        legend: { top: 'bottom' },
        series: [{
          name: '事件类型',
          type: 'pie',
          radius: ['40%', '70%'],
          avoidLabelOverlap: false,
          label: { show: false, position: 'center' },
          emphasis: { label: { show: true, fontSize: '20', fontWeight: 'bold', formatter: '{d}%\n{b}' } },
          labelLine: { show: false },
          data: []
        }],
        toolbox: { feature: { saveAsImage: {} } },
        backgroundColor: '#FFFFFF',
      });

      const data = await this.fetchDataWithRetry('/analysis/eventchar/event_type_distribution');
      if (data) {
          const chartData = data.map(item => ({
              name: item.event_type,
              value: item.count
          }));
          this.eventTypeChart.setOption({
              series: [{ data: chartData }]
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