package com.cl.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.cl.utils.PageUtils;
import com.cl.entity.SmsregistercodeEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.SmsregistercodeView;


/**
 * 短信验证码
 *
 * @author 
 * @email 
 * @date 2024-02-03 23:22:24
 */
public interface SmsregistercodeService extends IService<SmsregistercodeEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<SmsregistercodeView> selectListView(Wrapper<SmsregistercodeEntity> wrapper);
   	
   	SmsregistercodeView selectView(@Param("ew") Wrapper<SmsregistercodeEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<SmsregistercodeEntity> wrapper);
   	

}

