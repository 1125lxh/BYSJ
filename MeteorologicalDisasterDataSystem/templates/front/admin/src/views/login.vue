<template>
  <div class="login-container">
    <div class="login-box">
      <!-- Left Panel -->
      <div class="left-panel">
        <i class="panel-icon el-icon-data-analysis"></i>
      </div>
      <!-- Right Panel -->
      <div class="right-panel">
        <el-form :model="rulesForm" class="login-form" @submit.native.prevent="login">
          <h3 class="title">基于大数据的气象地质灾害数据可视化分析系统</h3>
          <h3 class="title">登录</h3>
          
          <el-form-item prop="username">
            <el-input
              v-model="rulesForm.username"
              placeholder="请输入用户名"
              prefix-icon="el-icon-user"
            ></el-input>
          </el-form-item>
          
          <el-form-item prop="password">
            <el-input
              v-model="rulesForm.password"
              type="password"
              placeholder="请输入密码"
              prefix-icon="el-icon-lock"
              show-password
            ></el-input>
          </el-form-item>
          
          <el-form-item v-if="roles.length > 1">
            <el-select v-model="rulesForm.role" placeholder="请选择角色" style="width: 100%;">
              <el-option 
                v-if="loginType==1||(loginType==2&&item.roleName!='管理员')" 
                v-for="item in roles" 
                :key="item.roleName" 
                :label="item.roleName" 
                :value="item.roleName" 
              />
            </el-select>
          </el-form-item>
          
          <el-form-item>
            <el-button class="login-btn" type="primary" @click.native.prevent="login" :loading="loading">登 录</el-button>
          </el-form-item>
          
          <div class="register-link">
            <el-button type="text" @click="register('yonghu')">没有账户？立即注册</el-button>
          </div>
        </el-form>
      </div>
    </div>
  </div>
</template>

<script>
import menu from "@/utils/menu";
export default {
  data() {
    return {
      baseUrl:this.$base.url,
      loginType: 1,
      rulesForm: {
        username: "",
        password: "",
        role: "",
      },
      menus: [],
      roles: [],
      tableName: "",
      loading: false,
    };
  },
  mounted() {
    let menus = menu.list();
    this.menus = menus;

    for (let i = 0; i < this.menus.length; i++) {
      if (this.menus[i].hasBackLogin=='是') {
        this.roles.push(this.menus[i])
      }
    }
  },
  methods: {
    register(tableName){
		this.$storage.set("loginTable", tableName);
		this.$router.push({path:'/register',query:{pageFlag:'register'}})
    },
    login() {
		if (!this.rulesForm.username) {
			this.$message.error("请输入用户名");
			return;
		}
		if (!this.rulesForm.password) {
			this.$message.error("请输入密码");
			return;
		}
		if(this.roles.length>1) {
			if (!this.rulesForm.role) {
				this.$message.error("请选择角色");
				return;
			}
			let menus = this.menus;
			for (let i = 0; i < menus.length; i++) {
				if (menus[i].roleName == this.rulesForm.role) {
					this.tableName = menus[i].tableName;
				}
			}
		} else {
			this.tableName = this.roles[0].tableName;
			this.rulesForm.role = this.roles[0].roleName;
		}
		this.loginPost()
    },
	loginPost() {
        this.loading = true;
		this.$http({
			url: `${this.tableName}/login?username=${this.rulesForm.username}&password=${this.rulesForm.password}`,
			method: "post"
		}).then(({ data }) => {
			if (data && data.code === 0) {
				this.$storage.set("Token", data.token);
				this.$storage.set("role", this.rulesForm.role);
				this.$storage.set("sessionTable", this.tableName);
				this.$storage.set("adminName", this.rulesForm.username);
				this.$router.replace({ path: "/" });
			} else {
				this.$message.error(data.msg);
			}
            this.loading = false;
		}).catch(() => {
            this.loading = false;
        });
	},
  }
}
</script>

<style lang="scss" scoped>
@keyframes float {
  0%, 100% { transform: translateY(0); }
  50% { transform: translateY(-10px); }
}

@keyframes fade-in-up {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.login-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  width: 100%;
  background-image: url('http://127.0.0.1:8080/MeteorologicalDisasterDataSystem/upload/bg.jpg');
  background-size: cover;
  background-position: center center;
  overflow: hidden;
}

.login-box {
  display: flex;
  width: 960px;
  height: 540px;
  border-radius: 12px;
  position: relative;
  background-color: rgba(255, 255, 255, 0.1);
  backdrop-filter: blur(12px);
  -webkit-backdrop-filter: blur(12px);
  animation: fade-in-up 0.8s ease-out;
  border: 1px solid rgba(255, 255, 255, 0.2);
  box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.3);
}

.left-panel, .right-panel {
  padding: 40px;
  display: flex;
  flex-direction: column;
  justify-content: center;
}

.left-panel {
  width: 30%;
  align-items: center;
  border-right: 1px solid rgba(255, 255, 255, 0.1);
  .panel-icon {
    font-size: 150px;
    color: #ffffff;
    animation: float 6s ease-in-out infinite;
    text-shadow: 0 0 20px rgba(255, 255, 255, 0.5);
  }
}

.right-panel {
  width: 70%;
  padding: 50px;
  text-align: center;
}

.title {
  font-size: 26px;
  font-weight: 600;
  color: #ffffff;
  margin-bottom: 30px;
  text-align: left;
  line-height: 1.4;
  text-shadow: none;
  text-align: center;
}

::v-deep .el-input__inner {
  height: 48px;
  line-height: 48px;
  border-radius: 8px;
  background-color: rgba(255, 255, 255, 0.1);
  border: 1px solid rgba(255, 255, 255, 0.3);
  color: #ffffff;
  transition: all 0.3s ease;
  caret-color: #ffffff;

  &:focus {
    border-color: #ffffff;
    background-color: rgba(255, 255, 255, 0.2);
    box-shadow: none;
  }
}

::v-deep .el-input__icon {
  line-height: 48px;
  font-size: 16px;
  color: rgba(255, 255, 255, 0.7);
}
::v-deep .el-input__suffix .el-input__suffix-inner i {
    color: rgba(255, 255, 255, 0.7) !important;
}

.login-btn {
  width: 100%;
  height: 48px;
  border-radius: 8px;
  font-size: 16px;
  letter-spacing: 4px;
  font-weight: bold;
  background: linear-gradient(to right, #667eea, #764ba2);
  border: none;
  color: #ffffff;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
  transition: all 0.3s ease;

  &:hover {
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
    transform: translateY(-2px);
  }
}

.register-link {
  text-align: right;
  margin-top: 10px;

  .el-button--text {
    color: rgba(255, 255, 255, 0.7);
    transition: all 0.3s ease;

    &:hover {
      color: #ffffff;
      text-shadow: none;
    }
  }
}

// Dropdown styles
::v-deep .el-select-dropdown {
    background-color: rgba(30, 40, 50, 0.95) !important;
    border: 1px solid rgba(255, 255, 255, 0.3) !important;
    backdrop-filter: blur(10px);
}
::v-deep .el-select-dropdown__item {
    color: #f0f0f0;
    &.hover, &:hover {
        background-color: rgba(255, 255, 255, 0.1) !important;
    }
    &.selected {
        color: #fff;
        background-color: rgba(102, 126, 234, 0.5) !important;
    }
}
::v-deep .popper__arrow::after {
    border-bottom-color: rgba(30, 40, 50, 0.95) !important;
}
</style>
