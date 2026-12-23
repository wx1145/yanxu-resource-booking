import request from '@/utils/request'

/**
 * 分页模糊查询列表
 */
export function getSpacePageList(params) {
  return request({
    url: '/api/lab/list',
    method: 'get',
    params
  })
}

/**
 * 根据ID查询研发空间详情
 * @param {Number} lab_id
 * @returns
 */
export function getSpace(lab_id) {
  return request({
    url: `/api/lab/${lab_id}`,
    method: 'get'
  })
}

/**
 * 新增
 */
export function createSpaceApi(data) {
  return request({
    url: '/api/lab',
    method: 'post',
    data
  })
}

/**
 * 修改
 */
export function updateSpaceApi(labId, data) {
  return request({
    url: `/api/lab/${labId}`,
    method: 'put',
    data
  })
}

/**
 * 删除
 */
export function deleteSpaceApi(labId) {
  return request({
    url: `/api/lab/${labId}`,
    method: 'delete'
  })
}
