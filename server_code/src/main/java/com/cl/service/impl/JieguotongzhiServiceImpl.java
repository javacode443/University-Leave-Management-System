package com.cl.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.cl.utils.PageUtils;
import com.cl.utils.Query;


import com.cl.dao.JieguotongzhiDao;
import com.cl.entity.JieguotongzhiEntity;
import com.cl.service.JieguotongzhiService;
import com.cl.entity.view.JieguotongzhiView;

@Service("jieguotongzhiService")
public class JieguotongzhiServiceImpl extends ServiceImpl<JieguotongzhiDao, JieguotongzhiEntity> implements JieguotongzhiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<JieguotongzhiEntity> page = this.selectPage(
                new Query<JieguotongzhiEntity>(params).getPage(),
                new EntityWrapper<JieguotongzhiEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<JieguotongzhiEntity> wrapper) {
		  Page<JieguotongzhiView> page =new Query<JieguotongzhiView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
	@Override
	public List<JieguotongzhiView> selectListView(Wrapper<JieguotongzhiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public JieguotongzhiView selectView(Wrapper<JieguotongzhiEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
