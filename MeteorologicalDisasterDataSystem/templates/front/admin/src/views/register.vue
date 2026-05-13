<template>
  <div class="register-container">
    <el-form 
      ref="rgsForm" 
      class="register-form" 
      :model="ruleForm" 
      :rules="rules"
      @submit.native.prevent
    >
      <h3 class="title">基于大数据的气象地质灾害数据可视化分析系统</h3>
      <h3 class="title">注册</h3>
      
      <div class="form-row">
        <el-form-item prop="yonghuzhanghao">
          <el-input v-model="ruleForm.yonghuzhanghao" autocomplete="off" placeholder="用户账号" type="text" prefix-icon="el-icon-user-solid" />
        </el-form-item>
        <el-form-item prop="yonghuxingming">
          <el-input v-model="ruleForm.yonghuxingming" autocomplete="off" placeholder="用户姓名" type="text" prefix-icon="el-icon-s-custom" />
        </el-form-item>
      </div>
      
      <div class="form-row">
        <el-form-item prop="mima">
          <el-input v-model="ruleForm.mima" autocomplete="off" placeholder="密码" type="password" prefix-icon="el-icon-lock" show-password />
        </el-form-item>
        <el-form-item prop="mima2">
          <el-input v-model="ruleForm.mima2" autocomplete="off" placeholder="确认密码" type="password" prefix-icon="el-icon-check" show-password />
        </el-form-item>
      </div>
      
      <div class="form-row">
        <el-form-item prop="xingbie">
          <el-select v-model="ruleForm.xingbie" placeholder="请选择性别">
            <el-option v-for="(item,index) in yonghuxingbieOptions" :key="index" :label="item" :value="item"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item prop="nianling">
          <el-input v-model.number="ruleForm.nianling" autocomplete="off" placeholder="年龄" type="text" prefix-icon="el-icon-time" />
        </el-form-item>
      </div>

      <el-form-item prop="lianxifangshi">
        <el-input v-model="ruleForm.lianxifangshi" autocomplete="off" placeholder="联系方式" type="text" prefix-icon="el-icon-mobile-phone" />
      </el-form-item>

      <el-form-item prop="touxiang">
        <div class="upload-container">
            <span class="upload-label">头像</span>
            <file-upload
                tip=""
                action="file/upload"
                :limit="1"
                :multiple="false"
                :fileUrls="ruleForm.touxiang?ruleForm.touxiang:''"
                @change="yonghutouxiangUploadChange"
            ></file-upload>
        </div>
      </el-form-item>

      <el-form-item>
        <el-button class="register-btn" type="primary" @click="register()">注 册</el-button>
      </el-form-item>

      <div class="login-link">
        <el-button type="text" @click="close()">已有账号，直接登录</el-button>
      </div>
    </el-form>
  </div>
</template>

<script>
// Keep the script section as is, to preserve functionality
export default {
	data() {
		return {
			ruleForm: {
			},
			forgetForm: {},
            pageFlag : '',
			tableName:"",
			rules: {},
            yonghuxingbieOptions: [],
		};
	},
	mounted(){
		this.pageFlag = this.$route.query.pageFlag
		if(this.$route.query.pageFlag=='register'){
			
			let table = this.$storage.get("loginTable");
			this.tableName = table;
			if(this.tableName=='yonghu'){
				this.ruleForm = {
					yonghuzhanghao: '',
					mima: '',
					yonghuxingming: '',
					touxiang: '',
					xingbie: '',
					nianling: '',
					lianxifangshi: '',
				}
			}
			if ('yonghu' == this.tableName) {
				this.rules.yonghuzhanghao = [{ required: true, message: '请输入用户账号', trigger: 'blur' }]
			}
			if ('yonghu' == this.tableName) {
				this.rules.mima = [{ required: true, message: '请输入密码', trigger: 'blur' }]
			}
            this.rules.mima2 = [
                { required: true, message: '请再次输入密码', trigger: 'blur' },
                {
                    validator: (rule, value, callback) => {
                        if (value !== this.ruleForm.mima) {
                            callback(new Error('两次密码输入不一致'));
                        } else {
                            callback();
                        }
                    },
                    trigger: 'blur'
                }
            ];
			if ('yonghu' == this.tableName) {
				this.rules.yonghuxingming = [{ required: true, message: '请输入用户姓名', trigger: 'blur' }]
			}
			this.yonghuxingbieOptions = "男,女".split(',')
		}
	},
	methods: {
		close(){
			this.$router.push({ path: "/login" });
		},
        yonghutouxiangUploadChange(fileUrls) {
            this.ruleForm.touxiang = fileUrls;
        },
		// 注册
		register() {
            this.$refs.rgsForm.validate(valid => {
                if (valid) {
                    var url=this.tableName+"/register";
                    if(this.ruleForm.touxiang!=null) {
                        this.ruleForm.touxiang = this.ruleForm.touxiang.replace(new RegExp(this.$base.url,"g"),"");
                    }
                    if(`yonghu` == this.tableName && this.ruleForm.nianling &&(!this.$validate.isIntNumer(this.ruleForm.nianling))){
                        this.$message.error(`年龄应输入整数`);
                        return
                    }
                    if(`yonghu` == this.tableName && this.ruleForm.lianxifangshi &&(!this.$validate.isMobile(this.ruleForm.lianxifangshi))){
                        this.$message.error(`联系方式应输入手机格式`);
                        return
                    }
                    this.$http({
                        url: url,
                        method: "post",
                        data:this.ruleForm
                    }).then(({ data }) => {
                        if (data && data.code === 0) {
                            this.$message({
                                message: "注册成功",
                                type: "success",
                                duration: 1500,
                                onClose: () => {
                                    this.$router.replace({ path: "/login" });
                                }
                            });
                        } else {
                            this.$message.error(data.msg);
                        }
                    });
                }
            });
		}
	}
};
</script>

<style lang="scss" scoped>
@keyframes fade-in-up {
  from {
    opacity: 0;
    transform: translateY(30px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.register-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  width: 100%;
  background-image: url('http://127.0.0.1:8080/MeteorologicalDisasterDataSystem/upload/bg.jpg');
  background-size: cover;
  background-position: center center;
  overflow-y: auto;
  padding: 40px 0;
}

.register-form {
  width: 720px;
  padding: 40px;
  border-radius: 12px;
  position: relative;
  background-color: rgba(255, 255, 255, 0.1);
  backdrop-filter: blur(12px);
  -webkit-backdrop-filter: blur(12px);
  animation: fade-in-up 0.8s ease-out;
  border: 1px solid rgba(255, 255, 255, 0.2);
  box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.3);
}

.title {
  font-size: 24px;
  font-weight: 600;
  color: #ffffff;
  margin-bottom: 25px;
  text-align: center;
  line-height: 1.4;
  text-shadow: none;
}

.form-row {
  display: flex;
  justify-content: space-between;
  .el-form-item {
    width: 48%;
  }
}

::v-deep .el-form-item {
  margin-bottom: 20px;
}

::v-deep .el-input__inner, ::v-deep .el-select .el-input__inner {
  height: 44px;
  line-height: 44px;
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
::v-deep .el-input__icon, ::v-deep .el-select .el-input__icon {
  line-height: 44px;
  color: rgba(255, 255, 255, 0.7);
}
::v-deep .el-input__suffix .el-input__suffix-inner i {
    color: rgba(255, 255, 255, 0.7) !important;
}

.upload-container {
    display: flex;
    align-items: center;
    border: 1px solid rgba(255, 255, 255, 0.3);
    border-radius: 8px;
    padding: 5px 15px;
    background-color: rgba(255, 255, 255, 0.1);
    .upload-label {
        color: #ffffff;
        margin-right: 15px;
    }
    ::v-deep .el-upload-list__item, ::v-deep .el-upload--picture-card {
        width: 60px !important;
        height: 60px !important;
        line-height: 68px !important;
        border-radius: 6px;
        background-color: rgba(255, 255, 255, 0.15);
        border: 1px dashed rgba(255, 255, 255, 0.5);
    }
    ::v-deep .el-upload-list__item-thumbnail {
        object-fit: cover;
    }
}

.register-btn {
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
  margin-top: 10px;

  &:hover {
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
    transform: translateY(-2px);
  }
}

.login-link {
  text-align: center;
  margin-top: 15px;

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
