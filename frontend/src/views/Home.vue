<template>
  <div>
    <el-card shadow="never" style="margin-bottom: 16px">
      <div style="display: flex; justify-content: space-between; align-items: center; gap: 16px">
        <div>
          <div style="font-size: 18px; color: #333">欢迎您：{{ userInfo?.name || '成员' }}</div>
          <div style="font-size: 14px; color: #999; margin-top: 8px">
            欢迎使用研发资源预约平台，当前身份：{{ userInfo.role === 'member' ? '成员' : '管理员' }}
          </div>
        </div>

        <el-button type="primary" @click="router.push('/manager/ai-chat')">打开AI助手</el-button>
      </div>
    </el-card>

    <el-card shadow="never" style="margin-bottom: 16px">
      <div style="display: flex; align-items: center; gap: 50px">
        <div>
          可预约空间 <b style="margin-left: 5px; font-size: 18px">{{ openSpaceCount }}</b>
        </div>
        <div>
          我的预约 <b style="margin-left: 5px; font-size: 18px">{{ reservationCount }}</b>
        </div>
      </div>
    </el-card>

    <el-card shadow="never" style="margin-bottom: 16px">
      <template #header>
        <div style="font-size: 16px">
          <span>快捷入口</span>
        </div>
      </template>
      <div style="display: flex; flex-wrap: wrap; gap: 32px">
        <router-link
          v-for="(item, index) in shortcuts"
          :key="index"
          style="color: #409eff"
          :to="item.path"
          >{{ item.label }}</router-link
        >
      </div>
    </el-card>

    <div style="margin-bottom: 16px">
      <el-row :gutter="16">
        <el-col :span="8" v-for="(item, index) in features" :key="index">
          <el-card shadow="never">
            <div style="padding: 10px">
              <div style="font-size: 16px; font-weight: 600; color: #333">{{ item.title }}</div>
              <div
                style="
                  margin-top: 8px;
                  color: #666;
                  font-size: 13px;
                  line-height: 1.6;
                  min-height: 40px;
                "
              >
                {{ item.desc }}
              </div>
            </div>
          </el-card>
        </el-col>
      </el-row>
    </div>
  </div>
</template>

<script setup>
import { computed, ref } from 'vue'
import { getSpacePageList } from '@/api/spaces'
import { getReservationPageList } from '@/api/reservation'
import router from '@/router'
import { useUser } from '@/utils/user'
import { onMounted } from 'vue'

const { userInfo } = useUser()
const openSpaceCount = ref(0)
const reservationCount = ref(0)

const features = [
  {
    title: '资源预约',
    desc: '查看空间和设备，提交预约并跟踪审核进度'
  },
  {
    title: '使用规范',
    desc: '查询开放时间、预约规则和设备使用要求'
  },
  {
    title: '预约助手',
    desc: '描述所需资源和时段，核对信息后提交预约'
  }
]

const shortcuts = computed(() => {
  if (userInfo.value.role === 'member') {
    return [
      { label: 'AI 智能助手', path: '/manager/ai-chat' },
      { label: '研发空间列表', path: '/manager/spaces' },
      { label: '我的预约', path: '/manager/my-reservation' }
    ]
  }
  return [
    { label: '预约审核', path: '/manager/audit-reservation' },
    { label: '研发空间管理', path: '/manager/spaces-manage' },
    { label: '设备管理', path: '/manager/equipment' },
    { label: '用户管理', path: '/manager/user' }
  ]
})

onMounted(async () => {
  try {
    const res = await getSpacePageList({ page: 1, page_size: 1, status: 1 })
    if (res.code === 200) openSpaceCount.value = res.data?.total || 0
  } catch {
    openSpaceCount.value = 0
  }
  try {
    const res = await getReservationPageList({ page: 1, page_size: 1 })
    if (res.code === 200) reservationCount.value = res.data?.total || 0
  } catch {
    reservationCount.value = 0
  }
})
</script>
