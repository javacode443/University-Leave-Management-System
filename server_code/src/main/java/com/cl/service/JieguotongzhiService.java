package com.cl.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.cl.utils.PageUtils;
import com.cl.entity.JieguotongzhiEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.JieguotongzhiView;


/**
 * 结果通知
 *
 * @author 
 * @email 
 * @date 2024-02-03 23:22:24
 */
public interface JieguotongzhiService extends IService<JieguotongzhiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<JieguotongzhiView> selectListView(Wrapper<JieguotongzhiEntity> wrapper);
   	
   	JieguotongzhiView selectView(@Param("ew") Wrapper<JieguotongzhiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<JieguotongzhiEntity> wrapper);
   	

}

