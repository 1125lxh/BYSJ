import Vue from 'vue';
//配置路由
import VueRouter from 'vue-router'
Vue.use(VueRouter);
//1.创建组件
import Index from '@/views/index'
import Home from '@/views/home'
import Board from '@/views/board'
import Login from '@/views/login'
import NotFound from '@/views/404'
import UpdatePassword from '@/views/update-password'
import pay from '@/views/pay'
import register from '@/views/register'
import center from '@/views/center'
    import systemintro from '@/views/modules/systemintro/list'
    import yonghu from '@/views/modules/yonghu/list'
    import meteorologicaldisaster from '@/views/modules/meteorologicaldisaster/list'
    import systemnotice from '@/views/modules/systemnotice/list'
    import CorrelationAnalysis from '@/views/CorrelationAnalysis'
    import EventCharAnalysis from '@/views/EventCharAnalysis'
    import SpatialAnalysis from '@/views/SpatialAnalysis'
    import TemporalAnalysis from '@/views/TemporalAnalysis'
    import TextMiningAnalysis from '@/views/TextMiningAnalysis'


//2.配置路由   注意：名字
export const routes = [{
    path: '/',
    name: '系统首页',
    component: Index,
    children: [{
      // 这里不设置值，是把main作为默认页面
      path: '/',
      name: '系统首页',
      component: Home,
      meta: {icon:'', title:'center', affix: true}
    }, {
      path: '/updatePassword',
      name: '修改密码',
      component: UpdatePassword,
      meta: {icon:'', title:'updatePassword'}
    }, {
      path: '/pay',
      name: '支付',
      component: pay,
      meta: {icon:'', title:'pay'}
    }, {
      path: '/center',
      name: '个人信息',
      component: center,
      meta: {icon:'', title:'center'}
    }
      ,{
	path: '/systemintro',
        name: '系统简介',
        component: systemintro
      }
      ,{
	path: '/yonghu',
        name: '用户',
        component: yonghu
      }
      ,{
	path: '/meteorologicaldisaster',
        name: '气象地质灾害信息',
        component: meteorologicaldisaster
      }
      ,{
	path: '/systemnotice',
        name: '系统公告',
        component: systemnotice
      }
      ,{
    path: '/correlationanalysis',
        name: '关联对比分析',
        component: CorrelationAnalysis
      }
      ,{
    path: '/eventcharanalysis',
        name: '事件特征分析',
        component: EventCharAnalysis
      }
      ,{
    path: '/spatialanalysis',
        name: '空间分布分析',
        component: SpatialAnalysis
      }
      ,{
    path: '/temporalanalysis',
        name: '时间规律分析',
        component: TemporalAnalysis
      }
      ,{
    path: '/textmininganalysis',
        name: '文本挖掘分析',
        component: TextMiningAnalysis
      }
    ]
  },
  {
    path: '/login',
    name: 'login',
    component: Login,
    meta: {icon:'', title:'login'}
  },
  {
    path: '/board',
    name: 'board',
    component: Board,
    meta: {icon:'', title:'board'}
  },
  {
    path: '/register',
    name: 'register',
    component: register,
    meta: {icon:'', title:'register'}
  },
  {
    path: '*',
    component: NotFound
  }
]
//3.实例化VueRouter  注意：名字
const router = new VueRouter({
  mode: 'hash',
  /*hash模式改为history*/
  routes // （缩写）相当于 routes: routes
})
const originalPush = VueRouter.prototype.push
//修改原型对象中的push方法
VueRouter.prototype.push = function push(location) {
   return originalPush.call(this, location).catch(err => err)
}
router.beforeEach((to, from, next) => {
  next()
})
export default router;
