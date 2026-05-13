<template>
  <div class="app-container">
    <el-card class="box-card">
      <div slot="header" class="clearfix">
        <span>年度预警趋势分析</span>
      </div>
      <div id="yearlyTrendChart" style="width: 100%; height: 400px;"></div>
    </el-card>

    <el-row :gutter="20">
      <el-col :span="12">
        <el-card class="box-card">
          <div slot="header" class="clearfix">
            <span>月度预警分布</span>
          </div>
          <div id="monthlyDistributionChart" style="width: 100%; height: 400px;"></div>
        </el-card>
      </el-col>
      <el-col :span="12">
        <el-card class="box-card">
          <div slot="header" class="clearfix">
            <span>小时预警时段分析</span>
          </div>
          <div id="hourlyDistributionChart" style="width: 100%; height: 400px;"></div>
        </el-card>
      </el-col>
    </el-row>

    <el-card class="box-card">
      <div slot="header" class="clearfix">
        <span>预警持续时长分析 (单位：小时)</span>
      </div>
      <div id="durationDistributionChart" style="width: 100%; height: 400px;"></div>
    </el-card>
  </div>
</template>

<script>
import * as echarts from 'echarts';
import 'echarts/theme/royal.js';

export default {
  name: "TemporalAnalysis",
  data() {
    return {
      yearlyTrendChart: null,
      monthlyDistributionChart: null,
      hourlyDistributionChart: null,
      durationDistributionChart: null,
    };
  },
  mounted() {
    this.initYearlyTrendChart();
    this.initMonthlyDistributionChart();
    this.initHourlyDistributionChart();
    this.initDurationDistributionChart();
  },
  beforeDestroy() {
    if (this.yearlyTrendChart) this.yearlyTrendChart.dispose();
    if (this.monthlyDistributionChart) this.monthlyDistributionChart.dispose();
    if (this.hourlyDistributionChart) this.hourlyDistributionChart.dispose();
    if (this.durationDistributionChart) this.durationDistributionChart.dispose();
  },
  methods: {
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

    // 1.1 年度预警趋势分析 - 面积图
    async initYearlyTrendChart() {
      this.yearlyTrendChart = echarts.init(document.getElementById('yearlyTrendChart'), 'royal');
      this.yearlyTrendChart.setOption({
        tooltip: { trigger: 'axis', backgroundColor: '#fff', textStyle: { color: '#000' } },
        xAxis: { type: 'category', boundaryGap: false, data: [] },
        yAxis: { type: 'value', name: '预警次数', minInterval: 1 },
        series: [{ name: '预警次数', type: 'line', areaStyle: {}, data: [], symbol: 'circle', symbolSize: 6 }],
        dataZoom: [{ type: 'inside' }, { type: 'slider' }],
        toolbox: { feature: { saveAsImage: {} } },
        backgroundColor: '#FFFFFF',
      });
      const data = await this.fetchDataWithRetry('/analysis/temporal/yearly_trend');
      if (data) {
        this.yearlyTrendChart.setOption({
          xAxis: { data: data.map(item => item.year) },
          series: [{ data: data.map(item => item.warning_count) }]
        });
      }
    },

    // 1.2 月度预警分布分析 - 柱状图
    async initMonthlyDistributionChart() {
      this.monthlyDistributionChart = echarts.init(document.getElementById('monthlyDistributionChart'), 'royal');
      this.monthlyDistributionChart.setOption({
        tooltip: { trigger: 'axis', backgroundColor: '#fff', textStyle: { color: '#000' } },
        xAxis: { type: 'category', data: Array.from({length: 12}, (_, i) => `${i + 1}月`) },
        yAxis: { type: 'value', name: '预警次数', minInterval: 1 },
        series: [{ 
          name: '预警次数', 
          type: 'bar', 
          data: []
        }],
        dataZoom: [{ type: 'inside' }, { type: 'slider' }],
        toolbox: { feature: { saveAsImage: {} } },
        backgroundColor: '#FFFFFF',
      });
      const data = await this.fetchDataWithRetry('/analysis/temporal/monthly_distribution');
      if (data) {
          const counts = new Array(12).fill(0);
          data.forEach(item => {
              counts[item.month - 1] = item.warning_count;
          });
          this.monthlyDistributionChart.setOption({
              series: [{ data: counts }]
          });
      }
    },

    // 1.3 小时预警时段分析 - 平滑折线图
    async initHourlyDistributionChart() {
      this.hourlyDistributionChart = echarts.init(document.getElementById('hourlyDistributionChart'), 'royal');
      this.hourlyDistributionChart.setOption({
        tooltip: { trigger: 'axis', backgroundColor: '#fff', textStyle: { color: '#000' } },
        xAxis: { type: 'category', data: Array.from({length: 24}, (_, i) => `${i}:00`) },
        yAxis: { type: 'value', name: '预警次数', minInterval: 1 },
        series: [{ name: '预警次数', type: 'line', smooth: true, data: [] }],
        dataZoom: [{ type: 'inside' }, { type: 'slider' }],
        toolbox: { feature: { saveAsImage: {} } },
        backgroundColor: '#FFFFFF',
      });
       const data = await this.fetchDataWithRetry('/analysis/temporal/hourly_distribution');
       if (data) {
           const counts = new Array(24).fill(0);
           let maxCount = 0;
           let maxHour = 0;
           data.forEach(item => {
               counts[item.hour] = item.warning_count;
               if(item.warning_count > maxCount){
                   maxCount = item.warning_count;
                   maxHour = item.hour;
               }
           });
           this.hourlyDistributionChart.setOption({
               series: [{ 
                 data: counts,
                 markPoint: {
                     data: [{
                         name: '峰值',
                         value: `${maxCount}次`,
                         coord: [maxHour, maxCount]
                     }]
                 }
                }]
           });
       }
    },

    // 1.4 预警持续时长分析 - 水平条形图
    async initDurationDistributionChart() {
      this.durationDistributionChart = echarts.init(document.getElementById('durationDistributionChart'), 'royal');
      this.durationDistributionChart.setOption({
        tooltip: {
          trigger: 'axis',
          axisPointer: { type: 'shadow' },
          formatter: '{b}: {c} 小时',
          backgroundColor: '#fff',
          textStyle: { color: '#000' }
        },
        grid: {
          left: '3%',
          right: '4%',
          bottom: '3%',
          containLabel: true
        },
        xAxis: {
          type: 'value',
          boundaryGap: [0, 0.01],
          name: '小时'
        },
        yAxis: {
          type: 'category',
          data: ['最长时长', '平均时长', '最短时长']
        },
        series: [
          {
            name: '时长',
            type: 'bar',
            barWidth: '60%',
            data: [],
            label: {
              show: true,
              position: 'right',
              formatter: '{c} h'
            }
          }
        ],
        toolbox: { feature: { saveAsImage: {} } },
        backgroundColor: '#FFFFFF',
      });

      const data = await this.fetchDataWithRetry('/analysis/temporal/duration_distribution');
      if (data && data.length > 0) {
        const record = data[0];
        this.durationDistributionChart.setOption({
          series: [
            {
              data: [
                { value: parseFloat(record.max_duration_hours.toFixed(2)), itemStyle: { color: '#ee6666' } },
                { value: parseFloat(record.average_duration_hours.toFixed(2)), itemStyle: { color: '#fac858' } },
                { value: parseFloat(record.min_duration_hours.toFixed(2)), itemStyle: { color: '#91cc75' } }
              ]
            }
          ]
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