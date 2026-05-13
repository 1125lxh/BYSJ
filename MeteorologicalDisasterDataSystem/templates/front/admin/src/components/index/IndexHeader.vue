<template>
	<div class="navbar">
		<div class="title">
			<span class="title-name">{{this.$project.projectName}}</span>
		</div>
		
		<div class="right-menu">
			<el-button v-if="$storage.get('role') == '管理员'" class="board-btn" type="primary" @click="toBoard" icon="el-icon-data-board">
                大屏展示
            </el-button>

			<el-dropdown @command="handleCommand" trigger="click" class="avatar-container">
			  <div class="avatar-wrapper">
			    <img :src="avatar?this.$base.url + avatar : require('@/assets/img/avator.png')" class="user-avatar">
			    <span class="user-name">{{this.$storage.get('adminName')}}</span>
			    <i class="el-icon-caret-bottom" />
			  </div>
			  <el-dropdown-menu slot="dropdown" class="user-dropdown">
			      <el-dropdown-item command="/">
					  <i class="el-icon-s-home"></i>
					  <span>首页</span>
				  </el-dropdown-item>
				  <el-dropdown-item command="center">
					  <i class="el-icon-user"></i>
					  <span>个人信息</span>
				  </el-dropdown-item>
			      <el-dropdown-item command="logout">
					  <i class="el-icon-switch-button"></i>
					  <span>退出登录</span>
				  </el-dropdown-item>
			  </el-dropdown-menu>
			</el-dropdown>
		</div>
		
	</div>
</template>

<script>
	import axios from 'axios'
	export default {
		data() {
			return {
				dialogVisible: false,
				ruleForm: {},
				user: null,
				// 时间
				times: '',
				// 天气
				weather: {},
				avatar: this.$storage.get('headportrait') || '',
			};
		},
		created() {
			this.$nextTick(() => {
				// 获取时间
				this.setTimes()
			})
			// 获取天气
			this.getWeather()
		},
		computed: {
		},
		mounted() {
			let sessionTable = this.$storage.get("sessionTable")
			this.$http({
				url: sessionTable + '/session',
				method: "get"
			}).then(({
				data
			}) => {
				if (data && data.code === 0) {
					if(sessionTable == 'yonghu') {
						this.$storage.set('headportrait',data.data.touxiang)
						this.avatar = data.data.touxiang
					}
					if(sessionTable == 'users') {
						this.$storage.set('headportrait',data.data.image)
						this.avatar = data.data.image
					}
					this.$storage.set('userForm',JSON.stringify(data.data))
					this.user = data.data;
					this.$storage.set('userid',data.data.id);
				} else {
					let message = this.$message
					message.error(data.msg);
				}
			});
		},
		methods: {
			// 获取当前时间
			setTimes() {
				setInterval(()=>{
					let d = new Date()
					this.times = d.getFullYear() + '-' + (d.getMonth() + 1) + '-' + d.getDate() + ' ' + d.getHours() + ':' + d.getMinutes() + ':' + d.getSeconds()
				},1000)
			},
			// 获取当前城市天气
			getWeather(){
				axios({
					method: 'get',
					url: 'http://v0.yiketianqi.com/free/day?appid=69475998&appsecret=rldbX1Zl'
				}).then(res => {
					this.weather = res.data
				})
			},
			handleCommand(name) {
				if (name == 'front') {
					this.onIndexTap()
				} else if (name == 'logout') {
					this.onLogout()
				} else if (name == 'backUp'){
					this.backUp()
				} else {
					let router = this.$router
					if (name === '/') {
						router.push(name)
						return
					}
					name = '/'+name
					router.push(name)
				}
			},
			
			onLogout() {
				let storage = this.$storage
				let router = this.$router
				storage.clear()
				this.$store.dispatch('tagsView/delAllViews')
				router.replace({
					name: "login"
				});
			},
			onIndexTap(){
				window.location.href = `${this.$base.indexUrl}`
			},
            toBoard(){
                let routeData = this.$router.resolve({ path: '/board'});
                window.open(routeData.href, '_blank');
            },
		}
	};
</script>


<style lang="scss" scoped>
.navbar {
	height: 60px;
	overflow: hidden;
	position: relative;
	background: #fff;
	box-shadow: 0 1px 4px rgba(0,21,41,.08);
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 0 20px;
	margin-bottom: 10px;

	.title {
		.title-name {
			color: #303133;
			font-size: 22px;
			font-weight: 600;
		}
	}

	.right-menu {
		display: flex;
		align-items: center;

		.board-btn {
            margin-right: 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            color: white;
            transition: all 0.3s ease-in-out;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
			font-weight: 500;

            &:hover {
                transform: translateY(-3px) scale(1.05);
                box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
            }
        }

		.avatar-container {
			cursor: pointer;
			.avatar-wrapper {
				display: flex;
				align-items: center;
				position: relative;

				.user-avatar {
					width: 40px;
					height: 40px;
					border-radius: 50%;
				}

				.user-name {
					margin: 0 8px;
					color: #606266;
				}

				.el-icon-caret-bottom {
					font-size: 12px;
					color: #606266;
				}
			}
		}
	}
}

.user-dropdown {
	::v-deep .el-dropdown-menu__item {
		display: flex;
		align-items: center;
		
		i {
			margin-right: 8px;
			font-size: 16px;
			width: 18px;
            text-align: center;
		}
	}
	::v-deep .el-dropdown-menu__item--divided {
		margin-top: 6px;
	}
}
</style>
