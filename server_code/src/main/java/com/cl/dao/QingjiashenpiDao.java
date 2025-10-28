package com.cl.dao;

import com.cl.entity.QingjiashenpiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.QingjiashenpiView;


/**
 * 请假审批
 * 
 * @author 
 * @email 
 * @date 2024-02-03 23:22:24
 */
public interface QingjiashenpiDao extends BaseMapper<QingjiashenpiEntity> {
	
	List<QingjiashenpiView> selectListView(@Param("ew") Wrapper<QingjiashenpiEntity> wrapper);

	List<QingjiashenpiView> selectListView(Pagination page,@Param("ew") Wrapper<QingjiashenpiEntity> wrapper);
	
	QingjiashenpiView selectView(@Param("ew") Wrapper<QingjiashenpiEntity> wrapper);
	

    List<Map<String, Object>> selectValue(@Param("params") Map<String, Object> params,@Param("ew") Wrapper<QingjiashenpiEntity> wrapper);

    List<Map<String, Object>> selectTimeStatValue(@Param("params") Map<String, Object> params,@Param("ew") Wrapper<QingjiashenpiEntity> wrapper);

    List<Map<String, Object>> selectGroup(@Param("params") Map<String, Object> params,@Param("ew") Wrapper<QingjiashenpiEntity> wrapper);



}
