<template>
  <div class="board-container">
    <header class="board-header">
      <h1>基于大数据的气象地质灾害数据可视化分析系统大屏</h1>
      <router-link to="/" class="home-button">
        返回首页
      </router-link>
    </header>

    <main class="board-main">
      <!-- Map -->
      <div class="chart-item chart-item-1">
        <div class="chart-title">各行政区预警频次 (Top 15)</div>
        <div id="area-freq-chart" class="chart-content"></div>
      </div>

      <!-- Yearly Trend -->
      <div class="chart-item chart-item-2">
        <div class="chart-title">年度预警趋势</div>
        <div id="yearly-trend-chart" class="chart-content"></div>
      </div>
      
      <!-- Level Distribution -->
      <div class="chart-item chart-item-3">
        <div class="chart-title">预警等级分布</div>
        <div id="level-dist-chart" class="chart-content"></div>
      </div>
      
      <!-- Word Cloud -->
      <div class="chart-item chart-item-4">
        <div class="chart-title">预警内容高频词</div>
        <div id="wordcloud-chart" class="chart-content"></div>
      </div>
      
      <!-- Level-Month Heatmap -->
      <div class="chart-item chart-item-5">
        <div class="chart-title">预警等级-月份关联热力图</div>
        <div id="heatmap-chart" class="chart-content"></div>
      </div>
      
      <!-- Duration by Level -->
      <div class="chart-item chart-item-6">
        <div class="chart-title">不同等级平均持续时长(h)</div>
        <div id="duration-level-chart" class="chart-content"></div>
      </div>

      <!-- Level Composition by Area -->
      <div class="chart-item chart-item-7">
        <div class="chart-title">各区预警等级构成</div>
        <div id="level-composition-chart" class="chart-content"></div>
      </div>

      <!-- Hotspot Evolution -->
      <div class="chart-item chart-item-8">
        <div class="chart-title">历年高发灾害区域演变</div>
        <div id="hotspot-evo-chart" class="chart-content"></div>
      </div>

      <!-- Hourly Distribution -->
      <div class="chart-item chart-item-9">
        <div class="chart-title">小时预警时段分析</div>
        <div id="hourly-dist-chart" class="chart-content"></div>
      </div>
    </main>
  </div>
</template>

<script>
import * as echarts from 'echarts';
import 'echarts-wordcloud';
import china from '@/components/echarts/china.json';

// Echarts 主题配置 - "科技活力"
const theme = {
  color: ['#38FFDD', '#FF6C11', '#00EDFF', '#FF54B0', '#FFC107', '#9D4EDD'],
  backgroundColor: 'rgba(0,0,0,0)',
  textStyle: {
    color: '#E2FCEF',
  },
  title: {
    textStyle: {
      color: '#FFFFFF',
    },
    subtextStyle: {
        color: '#aaaaaa'
    }
  },
  line: {
    itemStyle: {
        borderWidth: 1
    },
    lineStyle: {
        width: 2
    },
    symbolSize: 4,
    symbol: 'circle',
    smooth: true
  },
  bar: {
    itemStyle: {
        barBorderWidth: 0,
        barBorderColor: '#ccc'
    }
  },
  pie: {
    itemStyle: {
        borderWidth: 0,
        borderColor: '#ccc'
    }
  },
  scatter: {
    itemStyle: {
        borderWidth: 0,
        borderColor: '#ccc'
    }
  },
  visualMap: {
    textStyle: {
        color: '#fff'
    }
  },
  dataZoom: {
    textStyle: {
        color: '#fff'
    },
    handleStyle: {
        color: '#38FFDD'
    },
    dataBackground: {
        areaStyle: {
            color: 'rgba(255,255,255,0.1)'
        }
    }
  },
  grid: {
    top: '15%',
    left: '3%',
    right: '4%',
    bottom: '3%',
    containLabel: true,
  },
};

export default {
  name: 'Board',
  data() {
    return {
      charts: {},
    };
  },
  mounted() {
    echarts.registerMap('china', china);
    echarts.registerTheme('tech', theme);
    this.initAllCharts();
    window.addEventListener('resize', this.resizeAllCharts);
  },
  beforeDestroy() {
    window.removeEventListener('resize', this.resizeAllCharts);
    Object.values(this.charts).forEach(chart => {
      if (chart) chart.dispose();
    });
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
            console.error(`请求失败: ${url}`, error.message);
            this.$message.error(`请求失败: ${url}`);
            throw error;
          }
          await new Promise(resolve => setTimeout(resolve, delay));
        }
      }
    },
    resizeAllCharts() {
      Object.values(this.charts).forEach(chart => {
        if (chart) chart.resize();
      });
    },
    initChart(id) {
      const chartInstance = echarts.init(document.getElementById(id), 'tech');
      this.charts[id] = chartInstance;
      return chartInstance;
    },
    initAllCharts() {
      this.initAreaFrequencyChart();
      this.initYearlyTrendChart();
      this.initLevelDistChart();
      this.initWordCloudChart();
      this.initHeatmapChart();
      this.initDurationLevelChart();
      this.initLevelCompositionChart();
      this.initHotspotEvoChart();
      this.initHourlyDistChart();
    },
    // 1. 各行政区预警频次 (水平条形图)
    async initAreaFrequencyChart() {
      const chart = this.initChart('area-freq-chart');
      chart.setOption({
        tooltip: { trigger: 'axis', axisPointer: { type: 'shadow' } },
        grid: { left: '25%' },
        xAxis: { type: 'value', name: '次数' },
        yAxis: { type: 'category', data: [], inverse: true },
        series: [{ name: '预警频次', type: 'bar', data: [], label: { show: true, position: 'right' } }]
      });

      const data = await this.fetchDataWithRetry('/analysis/spatial/area_frequency');
      if (data) {
        const cleanedData = {};
        data.forEach(item => {
          const cleanedName = item.area.replace(/^(我市|现对我市|全市)/, '').replace(/陆域$/, '陆地');
          if (cleanedName.includes('等') || cleanedName.includes('(') || cleanedName.length > 10 || cleanedName.length < 2) return;
          cleanedData[cleanedName] = (cleanedData[cleanedName] || 0) + item.warning_count;
        });
        const aggregatedData = Object.keys(cleanedData).map(name => ({
          area: name,
          warning_count: cleanedData[name]
        }));
        
        const sortedData = aggregatedData.sort((a, b) => b.warning_count - a.warning_count).slice(0, 15);

        chart.setOption({
          yAxis: { data: sortedData.map(item => item.area).reverse() },
          series: [{ data: sortedData.map(item => item.warning_count).reverse() }]
        });
      }
    },
    // 2. 年度预警趋势 (面积图)
    async initYearlyTrendChart() {
      const chart = this.initChart('yearly-trend-chart');
      chart.setOption({
        tooltip: { trigger: 'axis' },
        xAxis: { type: 'category', boundaryGap: false, data: [] },
        yAxis: { type: 'value', name: '次数' },
        dataZoom: [{ type: 'inside' }],
        series: [{
          name: '预警次数',
          type: 'line',
          areaStyle: {
            color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
              { offset: 0, color: 'rgba(56, 255, 221, 0.5)' },
              { offset: 1, color: 'rgba(56, 255, 221, 0)' }
            ])
          },
          data: [],
        }],
      });
      const data = await this.fetchDataWithRetry('/analysis/temporal/yearly_trend');
      if (data) {
        chart.setOption({
          xAxis: { data: data.map(item => item.year) },
          series: [{ data: data.map(item => item.warning_count) }]
        });
      }
    },
    // 3. 预警等级分布 (玫瑰图)
    async initLevelDistChart() {
      const chart = this.initChart('level-dist-chart');
      chart.setOption({
        tooltip: { trigger: 'item', formatter: '{b}: {c}次 ({d}%)' },
        legend: { orient: 'vertical', left: 'left', textStyle: {color: '#fff'} },
        series: [{
          name: '预警等级',
          type: 'pie',
          radius: ['30%', '80%'],
          center: ['65%', '50%'],
          roseType: 'area',
          itemStyle: { borderRadius: 5 },
          label: { show: true, formatter: '{b}\n{d}%' },
          data: [],
        }],
      });
      const data = await this.fetchDataWithRetry('/analysis/eventchar/level_distribution');
      if (data) {
        chart.setOption({
          series: [{ data: data.map(item => ({ name: item.warning_level, value: item.count })) }]
        });
      }
    },
    // 4. 预警内容高频词 (词云图)
    async initWordCloudChart() {
      const chart = this.initChart('wordcloud-chart');
      chart.setOption({
        tooltip: { show: true },
        series: [{
          type: 'wordCloud',
          shape: 'circle',
          sizeRange: [12, 50],
          rotationRange: [-90, 90],
          textStyle: {
            color: () => `rgb(${[
              Math.round(Math.random() * 160 + 95),
              Math.round(Math.random() * 160 + 95),
              Math.round(Math.random() * 160 + 95)
            ].join(',')})`
          },
          data: [],
        }],
      });
      const data = await this.fetchDataWithRetry('/analysis/textmining/word_frequency');
      if (data) {
        chart.setOption({
          series: [{ data: data.map(item => ({ name: item.word, value: item.count })) }]
        });
      }
    },
    // 5. 预警等级-月份关联 (热力图)
    async initHeatmapChart() {
      const chart = this.initChart('heatmap-chart');
      chart.setOption({
        tooltip: { position: 'top' },
        grid: { height: '60%', top: '10%' },
        xAxis: { type: 'category', data: Array.from({length: 12}, (_, i) => `${i + 1}月`) },
        yAxis: { type: 'category', data: ['红色', '橙色', '黄色'] },
        visualMap: {
          min: 0,
          max: 10, // 动态设置
          calculable: true,
          orient: 'horizontal',
          left: 'center',
          right: '10%',
          bottom: '5%',
        },
        series: [{
          name: '预警次数',
          type: 'heatmap',
          data: [],
          label: { show: true },
        }],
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
                // 后端返回的数据可能没有所有等级，需要合并
                fullData[item.month - 1] = { ...fullData[item.month - 1], ...item };
            }
        });

        const heatmapData = [];
        let maxVal = 0;
        const levels = ['yellow_warning_count', 'orange_warning_count', 'red_warning_count'];
        
        fullData.forEach(item => {
          levels.forEach((level, levelIndex) => {
            const count = item[level] || 0;
            if(count > maxVal) maxVal = count;
            // [x, y, value] -> [month, level, count]
            heatmapData.push([item.month - 1, 2 - levelIndex, count]);
          });
        });
        chart.setOption({
            visualMap: {max: maxVal > 0 ? maxVal : 10 },
            series: [{ data: heatmapData }]
        });
      }
    },
    // 6. 不同等级平均持续时长 (条形图)
    async initDurationLevelChart() {
      const chart = this.initChart('duration-level-chart');
      chart.setOption({
        tooltip: { trigger: 'axis', axisPointer: { type: 'shadow' } },
        xAxis: { type: 'value', name: '小时' },
        yAxis: { type: 'category', data: [] },
        series: [{ name: '平均时长', type: 'bar', data: [], label: {show: true, position: 'right'} }]
      });
      const data = await this.fetchDataWithRetry('/analysis/eventchar/duration_by_level');
      if (data) {
        const levelOrder = ['红色', '橙色', '黄色', '未知'];
        const sortedData = data.sort((a, b) => {
            return levelOrder.indexOf(a.warning_level) - levelOrder.indexOf(b.warning_level);
        });

        chart.setOption({
          yAxis: { data: sortedData.map(item => item.warning_level) },
          series: [{ data: sortedData.map(item => parseFloat(item.average_duration_hours.toFixed(2))) }]
        });
      }
    },
    // 7. 各区预警等级构成 (堆叠柱状图)
    async initLevelCompositionChart() {
        const chart = this.initChart('level-composition-chart');
        chart.setOption({
            tooltip: { trigger: 'axis', axisPointer: { type: 'shadow' } },
            legend: { data: [], textStyle: { color: '#fff' } },
            grid: { right: '8%' },
            xAxis: { type: 'value', name: '预警次数' },
            yAxis: { type: 'category', data: [] },
            dataZoom: [{ type: 'inside', yAxisIndex: 0 }],
            series: [],
        });
        const data = await this.fetchDataWithRetry('/analysis/spatial/level_composition_by_area');
        if (data) {
            const areas = [...new Set(data.map(item => item.area))];
            const levels = [...new Set(data.map(item => item.warning_level))];
            const series = levels.map(level => ({
                name: level,
                type: 'bar',
                stack: 'total',
                label: { show: true, formatter: (p) => p.value > 0 ? p.value : '' },
                emphasis: { focus: 'series' },
                data: areas.map(area => {
                    const item = data.find(d => d.area === area && d.warning_level === level);
                    return item ? item.count : 0;
                })
            }));
            chart.setOption({
                legend: { data: levels },
                yAxis: { data: areas },
                series: series
            });
        }
    },
    // 8. 历年高发灾害区域演变 (凹凸图)
    async initHotspotEvoChart() {
        const chart = this.initChart('hotspot-evo-chart');
        const data = await this.fetchDataWithRetry('/analysis/correlation/hotspot_area_evolution');
        if (!data || data.length === 0) {
            chart.setOption({ title: { text: '暂无数据', left: 'center', top: 'center' } });
            return;
        }

        // 清理地区名称
        data.forEach(item => {
            item.area = item.area.replace(/^(我市|现对我市|全市)/, '');
        });

        const uniqueAreas = [...new Set(data.map(item => item.area))];
        const years = [...new Set(data.map(item => item.year))].sort();
        const maxRank = Math.max(...data.map(d => d.rank));

        const series = uniqueAreas.map(area => {
            const seriesData = years.map(year => {
                const record = data.find(d => d.year === year && d.area === area);
                return record ? [year, record.rank, record.count] : [year, null, null];
            });

            return {
                name: area,
                type: 'line',
                smooth: 0.5,
                symbol: 'circle',
                symbolSize: 10,
                emphasis: {
                    focus: 'series'
                },
                data: seriesData
            };
        });

        chart.setOption({
            tooltip: {
                trigger: 'item',
                formatter: params => {
                    if (!params.value || params.value[1] == null) return '';
                    return `${params.seriesName} (${params.value[0]})<br/>排名: ${params.value[1]}<br/>次数: ${params.value[2]}`;
                }
            },
            legend: {
                show: true,
                type: 'scroll',
                bottom: 5,
                textStyle: {
                    color: '#fff'
                }
            },
            grid: {
                left: '3%',
                right: '10%',
                bottom: '15%',
                containLabel: true
            },
            xAxis: {
                type: 'value',
                data: null,
                name: '年份',
                min: years[0],
                max: years[years.length - 1],
                interval: 1,
                axisLabel: {
                    formatter: '{value}'
                }
            },
            yAxis: {
                type: 'value',
                inverse: true,
                min: 1,
                max: maxRank,
                interval: 1,
                name: '排名'
            },
            series: series
        });
    },
    // 9. 小时预警时段分析 (折线图)
    async initHourlyDistChart() {
      const chart = this.initChart('hourly-dist-chart');
      chart.setOption({
        tooltip: { trigger: 'axis' },
        xAxis: { type: 'category', name: '小时', data: Array.from({length: 24}, (_, i) => `${i}:00`) },
        yAxis: { type: 'value', name: '次数' },
        dataZoom: [{ type: 'inside' }],
        series: [{ name: '预警次数', type: 'line', data: [] }],
      });
      const data = await this.fetchDataWithRetry('/analysis/temporal/hourly_distribution');
      if(data) {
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
        chart.setOption({
            series: [{ 
              data: counts,
              markPoint: {
                  data: [{ name: '峰值', coord: [maxHour, maxCount] }]
              }
            }]
        });
      }
    },
  },
};
</script>

<style scoped>
.board-container {
  background: #111218 url('http://127.0.0.1:8080/MeteorologicalDisasterDataSystem/upload/bg.jpg') no-repeat center center;
  background-size: cover;
  min-height: 100vh;
  padding: 20px;
  color: #fff;
  overflow: hidden;
}

.board-header {
  position: relative;
  text-align: center;
  margin-bottom: 20px;
}

.board-header h1 {
  font-size: 2.5rem;
  font-weight: bold;
  letter-spacing: 2px;
  background: linear-gradient(90deg, #38FFDD, #00EDFF, #FF54B0);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  text-shadow: 0 0 10px rgba(56, 255, 221, 0.5);
}

.home-button {
  position: absolute;
  top: 50%;
  right: 20px;
  transform: translateY(-50%);
  padding: 8px 20px;
  background: rgba(56, 255, 221, 0.1);
  border: 1px solid #38FFDD;
  color: #38FFDD;
  text-decoration: none;
  border-radius: 20px;
  transition: all 0.3s ease;
  font-size: 1rem;
}

.home-button:hover {
  background: #38FFDD;
  color: #111218;
  box-shadow: 0 0 15px #38FFDD;
}

.board-main {
  display: grid;
  grid-template-columns: repeat(12, 1fr);
  grid-auto-rows: minmax(300px, auto);
  gap: 20px;
}

.chart-item {
  background: rgba(30, 32, 48, 0.5);
  border: 1px solid rgba(56, 255, 221, 0.2);
  border-radius: 12px;
  backdrop-filter: blur(10px);
  -webkit-backdrop-filter: blur(10px);
  padding: 15px;
  box-shadow: 0 0 20px rgba(0, 0, 0, 0.5);
  display: flex;
  flex-direction: column;
  position: relative;
  overflow: hidden;
}

.chart-item::before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 2px;
  background: linear-gradient(90deg, transparent, #38FFDD);
  animation: scan 4s linear infinite;
}

@keyframes scan {
  0% { left: -100%; }
  50%, 100% { left: 100%; }
}


.chart-title {
  font-size: 1.1rem;
  font-weight: bold;
  color: #E2FCEF;
  margin-bottom: 10px;
  padding-left: 10px;
  border-left: 4px solid #38FFDD;
}

.chart-content {
  flex-grow: 1;
  width: 100%;
  height: 100%;
}

.chart-item-1 { grid-column: 1 / 6; grid-row: 1 / 3; } /* Map */
.chart-item-2 { grid-column: 6 / 10; grid-row: 1 / 2; } /* Yearly */
.chart-item-3 { grid-column: 10 / 13; grid-row: 1 / 2; } /* Level Dist */
.chart-item-4 { grid-column: 10 / 13; grid-row: 2 / 3; } /* Wordcloud */
.chart-item-5 { grid-column: 1 / 7; grid-row: 3 / 4; } /* Heatmap */
.chart-item-6 { grid-column: 6 / 10; grid-row: 2 / 3; } /* Duration Level */
.chart-item-7 { grid-column: 7 / 13; grid-row: 3 / 4; } /* Level Comp */
.chart-item-8 { grid-column: 1 / 5; grid-row: 4 / 5; } /* Hotspot Evo */
.chart-item-9 { grid-column: 5 / 13; grid-row: 4 / 5; } /* Hourly */

/* Fallback for smaller screens */
@media (max-width: 1200px) {
    .board-main {
        grid-template-columns: 1fr;
    }
    .chart-item {
        grid-column: auto !important;
        grid-row: auto !important;
        height: 400px; /* Fixed height for mobile */
    }
}
</style>
