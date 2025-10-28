	import {
		createRouter,
		createWebHashHistory
	} from 'vue-router'
	import qingjiashenpi from '@/views/qingjiashenpi/list'
	import qingjiashenqing from '@/views/qingjiashenqing/list'
	import jieguotongzhi from '@/views/jieguotongzhi/list'
	import xuesheng from '@/views/xuesheng/list'
	import xueshengRegister from '@/views/xuesheng/register'
	import xueshengCenter from '@/views/xuesheng/center'

export const routes = [{
		path: '/login',
		name: 'login',
		component: () => import('../views/login.vue')
	},{
		path: '/',
		name: '首页',
		component: () => import('../views/index'),
		children: [{
			path: '/',
			name: '首页',
			component: () => import('../views/HomeView.vue'),
			meta: {
				affix: true
			}
		}, {
			path: '/updatepassword',
			name: '修改密码',
			component: () => import('../views/updatepassword.vue')
		}
		
		,{
			path: '/xueshengCenter',
			name: '学生个人中心',
			component: xueshengCenter
		}
		,{
			path: '/qingjiashenpi',
			name: '请假审批',
			component: qingjiashenpi
		}
		,{
			path: '/qingjiashenqing',
			name: '请假申请',
			component: qingjiashenqing
		}
		,{
			path: '/jieguotongzhi',
			name: '结果通知',
			component: jieguotongzhi
		}
		,{
			path: '/xuesheng',
			name: '学生',
			component: xuesheng
		}
		]
	},
	{
		path: '/xueshengRegister',
		name: '学生注册',
		component: xueshengRegister
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
