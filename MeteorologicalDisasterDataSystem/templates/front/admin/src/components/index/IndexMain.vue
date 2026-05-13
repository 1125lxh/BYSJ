<template>
	<div class="admin-layout">
		<index-aside :style='{"width":"220px","transition": "width 0.3s"}'></index-aside>

		<div class="main-container">
			<el-main>
				<!-- top -->
				<index-header />
				
				<div class="main-content-wrapper">
					<!-- breadcrumb -->
					<bread-crumbs :title="title" class="bread-crumbs"></bread-crumbs>
					
					<!-- TagsView -->
					<tags-view />
					
					<router-view class="router-view"></router-view>
				</div>
			</el-main>
		</div>
	</div>
</template>

<script>
	import IndexAside from '@/components/index/IndexAsideStatic'
	import IndexHeader from '@/components/index/IndexHeader'
	import TagsView from '@/components/index/TagsView'
	import menu from "@/utils/menu";
	export default {
		components: {
			IndexAside,
			IndexHeader,
			TagsView
		},
		data() {
			return {
				menuList: [],
				role: "",
				currentIndex: -2,
				itemMenu: [],
				title: '',
			};
		},
		mounted() {
			let menus = menu.list();
			this.menuList = menus;
			this.role = this.$storage.get("role");
		},
		created() {
			this.init();
		},
		methods: {
			init(){
				this.$nextTick(()=>{
					
				})
			},
			menuHandler(menu) {
				this.$router.push({
					name: menu.tableName
				});
				this.title = menu.menu;
			},
			titleChange(index, menus) {
				this.currentIndex = index
				this.itemMenu = menus;
			},
			homeChange(index) {
				this.itemMenu = [];
				this.title = ""
				this.currentIndex = index
				this.$router.push({
					name: 'home'
				});
			},
			centerChange(index) {
				this.itemMenu = [{
					"buttons": ["新增", "查看", "修改", "删除"],
					"menu": "修改密码",
					"tableName": "updatePassword"
				}, {
					"buttons": ["新增", "查看", "修改", "删除"],
					"menu": "个人信息",
					"tableName": "center"
				}];
				this.title = ""
				this.currentIndex = index
				this.$router.push({
					name: 'home'
				});
				
			}
		}
	};
</script>
<style lang="scss" scoped>
.admin-layout {
	display: flex;
	width: 100%;
	height: 100vh;
	background-color: #f3f4f6;
}

.main-container {
	flex: 1;
	display: flex;
	flex-direction: column;
	overflow: hidden;
}

.el-main {
	padding: 0;
	display: flex;
	flex-direction: column;
	height: 100%;
}

.main-content-wrapper {
	padding: 20px;
	flex: 1;
	overflow-y: auto;
	display: flex;
	flex-direction: column;
}

.router-view {
	flex: 1;
	background-color: #ffffff;
	padding: 20px;
	border-radius: 8px;
	margin-top: 10px;
	box-shadow: 0 1px 3px rgba(0,0,0,0.02), 0 1px 2px rgba(0,0,0,0.04);
}

// Remove default styles
a {
	text-decoration: none;
}
</style>
