<template>
  <div class="app-container">
    <el-card class="box-card">
      <div slot="header" class="clearfix">
        <span>预警内容高频词汇分析</span>
      </div>
      <div id="wordFrequencyChart" style="width: 100%; height: 400px;"></div>
    </el-card>

    <el-card class="box-card" style="margin-top: 20px;">
        <div slot="header" class="clearfix">
            <span>不同区域预警关键词差异分析</span>
             <el-select v-model="selectedArea" placeholder="请选择区域" @change="updateKeywordsByAreaChart" style="float: right; padding: 3px 0">
                <el-option
                v-for="item in areaOptions"
                :key="item"
                :label="item"
                :value="item">
                </el-option>
            </el-select>
        </div>
        <div id="keywordsByAreaChart" style="width: 100%; height: 400px;"></div>
    </el-card>

    <el-card class="box-card" style="margin-top: 20px;">
      <div slot="header" class="clearfix">
        <span>防御措施关键词分析</span>
      </div>
      <div id="protectiveMeasuresChart" style="width: 100%; height: 400px;"></div>
    </el-card>
  </div>
</template>

<script>
import * as echarts from 'echarts';
import 'echarts-wordcloud';
import 'echarts/theme/royal.js';

export default {
  name: "TextMiningAnalysis",
  data() {
    return {
      wordFrequencyChart: null,
      keywordsByAreaChart: null,
      protectiveMeasuresChart: null,
      keywordsByAreaData: [],
      areaOptions: [],
      selectedArea: ''
    };
  },
  mounted() {
    this.initWordFrequencyChart();
    this.initKeywordsByAreaChart();
    this.initProtectiveMeasuresChart();
  },
  beforeDestroy() {
    if (this.wordFrequencyChart) this.wordFrequencyChart.dispose();
    if (this.keywordsByAreaChart) this.keywordsByAreaChart.dispose();
    if (this.protectiveMeasuresChart) this.protectiveMeasuresChart.dispose();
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

    // 4.1 预警内容高频词汇分析 - 词云图
    async initWordFrequencyChart() {
      this.wordFrequencyChart = echarts.init(document.getElementById('wordFrequencyChart'), 'royal');
      this.wordFrequencyChart.setOption({
        tooltip: { show: true, backgroundColor: '#fff', textStyle: { color: '#000' } },
        series: [{
          type: 'wordCloud',
          shape: 'circle',
          sizeRange: [12, 60],
          rotationRange: [-90, 90],
          textStyle: {
            fontFamily: 'sans-serif',
            fontWeight: 'bold',
            color: function () {
              return 'rgb(' + [
                Math.round(Math.random() * 160),
                Math.round(Math.random() * 160),
                Math.round(Math.random() * 160)
              ].join(',') + ')';
            }
          },
          emphasis: { focus: 'self', textStyle: { textShadowBlur: 10, textShadowColor: '#333' } },
          data: []
        }],
        toolbox: { feature: { saveAsImage: {} } },
        backgroundColor: '#FFFFFF',
      });

      const data = await this.fetchDataWithRetry('/analysis/textmining/word_frequency');
      if (data) {
        const chartData = data.map(item => ({ name: item.word, value: item.count }));
        this.wordFrequencyChart.setOption({ series: [{ data: chartData }] });
      }
    },

    // 4.2 不同区域预警关键词差异分析 - 分组柱状图
    async initKeywordsByAreaChart() {
        this.keywordsByAreaChart = echarts.init(document.getElementById('keywordsByAreaChart'), 'royal');
        this.keywordsByAreaChart.setOption({
            tooltip: { trigger: 'axis', axisPointer: { type: 'shadow' }, backgroundColor: '#fff', textStyle: { color: '#000' } },
            grid: { left: '3%', right: '4%', bottom: '3%', containLabel: true },
            xAxis: { type: 'category', data: [], axisLabel: { interval: 0, rotate: 30 } },
            yAxis: { type: 'value', name: '词频' },
            series: [{ name: '词频', type: 'bar', data: [] }],
            toolbox: { feature: { saveAsImage: {} } },
            backgroundColor: '#FFFFFF',
        });

        const data = await this.fetchDataWithRetry('/analysis/textmining/keywords_by_area');
        if (data) {
            const aggregatedData = {};
            data.forEach(item => {
                // 清洗和规范化区域名称
                let cleanedName = item.area
                    .replace(/^(我市|现对我市|全市)/, '')
                    .replace(/陆域|陆地$/, '')
                    .replace(/新区$/, '区');

                // 过滤掉无效或过于复杂的名称
                if (!cleanedName || cleanedName.includes('等') || cleanedName.includes('(') || cleanedName.includes('和')) {
                    return;
                }

                if (!aggregatedData[cleanedName]) {
                    aggregatedData[cleanedName] = {};
                }
                // 聚合关键词词频
                aggregatedData[cleanedName][item.word] = (aggregatedData[cleanedName][item.word] || 0) + item.count;
            });

            const finalChartData = {};
            for (const area in aggregatedData) {
                // 对每个区域的关键词按词频排序
                finalChartData[area] = Object.keys(aggregatedData[area])
                    .map(word => ({ area, word, count: aggregatedData[area][word] }))
                    .sort((a, b) => b.count - a.count);
            }
            
            this.keywordsByAreaData = finalChartData;
            this.areaOptions = Object.keys(finalChartData).sort(); // 按字母排序
            if (this.areaOptions.length > 0) {
                this.selectedArea = this.areaOptions[0];
                this.updateKeywordsByAreaChart();
            }
        }
    },
    
    updateKeywordsByAreaChart() {
        if (!this.selectedArea) return;
        const areaData = this.keywordsByAreaData[this.selectedArea] || [];
        const top5Data = areaData.slice(0, 5);

        this.keywordsByAreaChart.setOption({
            xAxis: { data: top5Data.map(item => item.word) },
            series: [{ data: top5Data.map(item => item.count) }]
        });
    },

    // 4.3 防御措施关键词分析 - 漏斗图
    async initProtectiveMeasuresChart() {
      this.protectiveMeasuresChart = echarts.init(document.getElementById('protectiveMeasuresChart'), 'royal');
      this.protectiveMeasuresChart.setOption({
        tooltip: {
          trigger: 'item',
          formatter: '{b} : {c}次',
          backgroundColor: '#fff', 
          textStyle: { color: '#000' }
        },
        legend: {
          orient: 'vertical',
          left: '5%',
          top: 'center'
        },
        series: [
          {
            name: '关键词频次',
            type: 'funnel',
            left: '25%',
            width: '65%',
            sort: 'descending',
            gap: 2,
            label: {
              show: true,
              position: 'inside',
              formatter: '{b}',
              color: '#fff'
            },
            labelLine: {
              length: 10,
              lineStyle: {
                width: 1,
                type: 'solid'
              }
            },
            itemStyle: {
              borderColor: '#fff',
              borderWidth: 1
            },
            emphasis: {
              label: {
                fontSize: 20
              }
            },
            data: []
          }
        ],
        toolbox: { feature: { saveAsImage: {} } },
        backgroundColor: '#FFFFFF',
      });

      const data = await this.fetchDataWithRetry('/analysis/textmining/protective_measures_keywords');
      if (data && data.length > 0) {
        // Funnel chart data is typically sorted descending
        const chartData = data
          .map(item => ({ name: item.keyword, value: item.count || 0 }))
          .sort((a, b) => b.value - a.value);
        
        this.protectiveMeasuresChart.setOption({
          legend: {
            data: chartData.map(item => item.name)
          },
          series: [{
            data: chartData
          }]
        });
      } else {
        // Handle no data case
        this.protectiveMeasuresChart.setOption({
            title: null,
            legend: { data: [] },
            series: [{ data: [] }]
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