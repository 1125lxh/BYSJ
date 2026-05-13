<template>
	<div class="menu-preview">
		<el-scrollbar wrap-class="scrollbar-wrapper">
		  <div class="user-info-container">
		    <div class="user-nickname">{{this.$storage.get('adminName')}}</div>
		  </div>

		  <el-menu 
		  	:default-active="activeMenu" 
			:unique-opened="true"
		    class="main-menu" 
			:collapse-transition="false">
		    <el-menu-item class="home-menu-item" @click.native="menuHandler('')" index="/">
		        <i class="icon iconfont icon-shouye-zhihui"></i>
		        <span>系统首页</span>
		    </el-menu-item>
			
		    <el-submenu class="user-menu" index="user-center">
		      <template slot="title">
		        <i class="icon iconfont icon-kuaijiezhifu"></i>
		        <span>个人中心</span>
		      </template>
		      <el-menu-item index="/updatePassword" @click="menuHandler('updatePassword')">修改密码</el-menu-item>
		      <el-menu-item index="/center" @click="menuHandler('center')">个人信息</el-menu-item>
		    </el-submenu>

			<template v-for="(menu,index) in menuList.backMenu">
				<el-submenu v-if="menu.child.length > 1" :key="index" class="dynamic-menu" :index="index+2+''">
					<template slot="title">
						<i :class="icons[index]" class="el-icon-menu"></i>
						<span>{{menu.menu}}</span>
					</template>
					<el-menu-item v-for="(child,sort) in menu.child" :key="sort" :index="'/'+child.tableName" @click="menuHandler(child.tableName)">
						{{ child.menu }}
					</el-menu-item>
				</el-submenu>
				
				<el-menu-item v-else :key="index" class="dynamic-menu" @click="menuHandler(menu.child[0].tableName)" :index="'/'+menu.child[0].tableName">
				    <i :class="icons[index]" class="el-icon-menu"></i>
				    <span slot="title">{{menu.child[0].menu}}</span>
				</el-menu-item>
			</template>
		  </el-menu>
		</el-scrollbar>
	</div>
</template>

<script>
import menu from '@/utils/menu'
export default {
	data() {
		return {
			menuList: [],
			dynamicMenuRoutes: [],
			role: '',
			user: null,
			avatar:'',
			icons: [
				'el-icon-s-cooperation',
				'el-icon-s-order',
				'el-icon-s-platform',
				'el-icon-s-fold',
				'el-icon-s-unfold',
				'el-icon-s-operation',
				'el-icon-s-promotion',
				'el-icon-s-release',
				'el-icon-s-ticket',
				'el-icon-s-management',
				'el-icon-s-open',
				'el-icon-s-shop',
				'el-icon-s-marketing',
				'el-icon-s-flag',
				'el-icon-s-comment',
				'el-icon-s-finance',
				'el-icon-s-claim',
				'el-icon-s-custom',
				'el-icon-s-opportunity',
				'el-icon-s-data',
				'el-icon-s-check',
				'el-icon-s-grid',
				'el-icon-menu',
				'el-icon-chat-dot-square',
				'el-icon-message',
				'el-icon-postcard',
				'el-icon-position',
				'el-icon-microphone',
				'el-icon-close-notification',
				'el-icon-bangzhu',
				'el-icon-time',
				'el-icon-odometer',
				'el-icon-crop',
				'el-icon-aim',
				'el-icon-switch-button',
				'el-icon-full-screen',
				'el-icon-copy-document',
				'el-icon-mic',
				'el-icon-stopwatch',
			],
			menulistBorderBottom: {},
			verticalFlag: false,
			isCollapse: false,
			verticalStyle2: {},
			verticalIsMultiple: true,
		}
	},
	computed: {
		activeMenu() {
			const route = this.$route
			console.log(route)
			const {
				meta,
				path
			} = route
			// if st path, the sidebar will highlight the path you sete
			if (meta.activeMenu) {
				return meta.activeMenu
			}
			return path
		}
	},
	watch:{
		avatar(){
			this.$forceUpdate()
		},
	},
	mounted() {
		const menus = menu.list()
		if(menus) {
			this.menuList = menus
		} else {
			let params = {
				page: 1,
				limit: 1,
				sort: 'id',
			}
			
			this.$http({
				url: "menu/list",
				method: "get",
				params: params
			}).then(({
				data
			}) => {
				if (data && data.code === 0) {
					this.menuList = JSON.parse(data.data.list[0].menujson);
					this.$storage.set("menus", this.menuList);
				}
			})
		}
		this.role = this.$storage.get('role')
		
		for(let i=0;i<this.menuList.length;i++) {
			if(this.menuList[i].roleName == this.role) {
				this.menuList = this.menuList[i];
				break;
			}
		}
		this.styleChange()
		
		let sessionTable = this.$storage.get("sessionTable")
		this.$http({
			url: sessionTable + '/session',
			method: "get"
		}).then(({
			data
		}) => {
			if (data && data.code === 0) {
				if(sessionTable == 'yonghu') {
					this.avatar = data.data.touxiang
				}
				if(sessionTable=='users') {
					this.avatar = data.data.image
				}
				this.user = data.data;
			} else {
				let message = this.$message
				message.error(data.msg);
			}
		});
	},
	created(){
		this.icons.sort(()=>{
			return (0.5-Math.random())
		})
	},
	methods: {
		styleChange() {
			this.$nextTick(() => {
											})
		},
		menuHandler(name) {
			let router = this.$router
			name = '/'+name
			router.push(name)
		},
	}
}
</script>
<style lang="scss" scoped>
	.menu-preview {
	    height: 100%;
  background-color: #1f2937; // Dark background
}

.el-scrollbar {
  height: 100%;
}

::v-deep .scrollbar-wrapper {
  overflow-x: hidden !important;
}

.user-info-container {
  padding: 20px;
  text-align: center;
  .user-avatar {
    width: 60px;
    height: 60px;
    border-radius: 50%;
    margin-bottom: 10px;
  }
  .user-nickname {
    color: #e5e7eb;
    font-weight: 500;
  }
}

.main-menu {
  border-right: none;
  background-color: transparent;
  width: 100% !important;

  .el-menu-item,
  ::v-deep .el-submenu__title {
						height: 50px;
						line-height: 50px;
    color: #d1d5db; // Light gray text
				padding: 0 20px !important;
				font-size: 14px;

    i {
      margin-right: 12px;
      color: #9ca3af;
	  font-size: 18px;
    }

    &:hover {
      background-color: #374151; // Slightly lighter dark on hover
      color: #ffffff;
	  i {
		  color: #ffffff;
	  }
    }
  }

  .el-menu-item.is-active {
    background-color: #3b82f6; // Primary blue for active
    color: #ffffff;
	i {
		color: #ffffff;
	}
  }
  
  // Styles for nested menu items
  ::v-deep .el-menu {
	  background-color: #111827; // Even darker for submenus
	  .el-menu-item {
		  padding-left: 48px !important; // Indent sub-items
		  &:hover {
			  background-color: #374151;
		  }
		  &.is-active {
			  background-color: transparent; // No extra background for active sub-item
			  color: #3b82f6; // Highlight text with primary color
		  }
	  }
  }

  ::v-deep .el-submenu.is-active > .el-submenu__title {
      color: #ffffff !important;
  }
			}
</style>
