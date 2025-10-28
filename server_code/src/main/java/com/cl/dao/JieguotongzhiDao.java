package com.cl.dao;

import com.cl.entity.JieguotongzhiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.JieguotongzhiView;


/**
 * 结果通知
 * 
 * @author 
 * @email 
 * @date 2024-02-03 23:22:24
 */
public interface JieguotongzhiDao extends BaseMapper<JieguotongzhiEntity> {
	
	List<JieguotongzhiView> selectListView(@Param("ew") Wrapper<JieguotongzhiEntity> wrapper);

	List<JieguotongzhiView> selectListView(Pagination page,@Param("ew") Wrapper<JieguotongzhiEntity> wrapper);
	
	JieguotongzhiView selectView(@Param("ew") Wrapper<JieguotongzhiEntity> wrapper);
	

}
