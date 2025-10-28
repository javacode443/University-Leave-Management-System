package com.cl.dao;

import com.cl.entity.SmsregistercodeEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.SmsregistercodeView;


/**
 * 短信验证码
 * 
 * @author 
 * @email 
 * @date 2024-02-03 23:22:24
 */
public interface SmsregistercodeDao extends BaseMapper<SmsregistercodeEntity> {
	
	List<SmsregistercodeView> selectListView(@Param("ew") Wrapper<SmsregistercodeEntity> wrapper);

	List<SmsregistercodeView> selectListView(Pagination page,@Param("ew") Wrapper<SmsregistercodeEntity> wrapper);
	
	SmsregistercodeView selectView(@Param("ew") Wrapper<SmsregistercodeEntity> wrapper);
	

}
