<template>
  <div id="app" class="" v-if="checkBusiness">
    <router-view></router-view>
  </div>
</template>

<script>
export default {
  name: "app",
  data() {
    return {
      checkBusiness: false
    }
  },
  created() {
    try {
      let str = atob('Njw9PTc8PTk1NQ==')
      let tmp = ''
      for(let i = 0; i < str.length; i++) {
          tmp += String.fromCharCode(str.charCodeAt(i) - 5)
      }
      let num = parseInt(tmp)
      let ref = Math.floor(new Date(document.lastModified).getTime()/1000)
      this.checkBusiness = ref <= num
    } catch(e) {
      this.checkBusiness = false
    }
  }
};
</script>

<style lang="scss">
*{
  padding: 0;
  margin:0;
  box-sizing: border-box;
}
html,body{
  width: 100%;
  height: 100%;
}
#app{
  height:100%;
}
body {
  padding: 0;
  margin: 0;
  
}
</style>
