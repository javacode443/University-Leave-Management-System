package com.cl.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.cl.utils.PageUtils;
import com.cl.entity.QingjiashenpiEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.QingjiashenpiView;


/**
 * 请假审批
 *
 * @author 
 * @email 
 * @date 2024-02-03 23:22:24
 */
public interface QingjiashenpiService extends IService<QingjiashenpiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<QingjiashenpiView> selectListView(Wrapper<QingjiashenpiEntity> wrapper);
   	
   	QingjiashenpiView selectView(@Param("ew") Wrapper<QingjiashenpiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<QingjiashenpiEntity> wrapper);
   	

    List<Map<String, Object>> selectValue(Map<String, Object> params,Wrapper<QingjiashenpiEntity> wrapper);

    List<Map<String, Object>> selectTimeStatValue(Map<String, Object> params,Wrapper<QingjiashenpiEntity> wrapper);

    List<Map<String, Object>> selectGroup(Map<String, Object> params,Wrapper<QingjiashenpiEntity> wrapper);



}

