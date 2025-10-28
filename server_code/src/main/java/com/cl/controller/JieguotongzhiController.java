package com.cl.controller;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Map;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Date;
import java.util.List;
import javax.servlet.http.HttpServletRequest;

import com.cl.utils.ValidatorUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.cl.annotation.IgnoreAuth;

import com.cl.entity.JieguotongzhiEntity;
import com.cl.entity.view.JieguotongzhiView;

import com.cl.service.JieguotongzhiService;
import com.cl.service.TokenService;
import com.cl.utils.PageUtils;
import com.cl.utils.R;
import com.cl.utils.MPUtil;
import com.cl.utils.CommonUtil;
import java.io.IOException;

/**
 * 结果通知
 * 后端接口
 * @author 
 * @email 
 * @date 2024-02-03 23:22:24
 */
@RestController
@RequestMapping("/jieguotongzhi")
public class JieguotongzhiController {
    @Autowired
    private JieguotongzhiService jieguotongzhiService;



    


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,JieguotongzhiEntity jieguotongzhi,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("xuesheng")) {
			jieguotongzhi.setXuehao((String)request.getSession().getAttribute("username"));
		}
        EntityWrapper<JieguotongzhiEntity> ew = new EntityWrapper<JieguotongzhiEntity>();

		PageUtils page = jieguotongzhiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, jieguotongzhi), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,JieguotongzhiEntity jieguotongzhi, 
		HttpServletRequest request){
        EntityWrapper<JieguotongzhiEntity> ew = new EntityWrapper<JieguotongzhiEntity>();

		PageUtils page = jieguotongzhiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, jieguotongzhi), params), params));
        return R.ok().put("data", page);
    }

	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( JieguotongzhiEntity jieguotongzhi){
       	EntityWrapper<JieguotongzhiEntity> ew = new EntityWrapper<JieguotongzhiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( jieguotongzhi, "jieguotongzhi")); 
        return R.ok().put("data", jieguotongzhiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(JieguotongzhiEntity jieguotongzhi){
        EntityWrapper< JieguotongzhiEntity> ew = new EntityWrapper< JieguotongzhiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( jieguotongzhi, "jieguotongzhi")); 
		JieguotongzhiView jieguotongzhiView =  jieguotongzhiService.selectView(ew);
		return R.ok("查询结果通知成功").put("data", jieguotongzhiView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        JieguotongzhiEntity jieguotongzhi = jieguotongzhiService.selectById(id);
		jieguotongzhi = jieguotongzhiService.selectView(new EntityWrapper<JieguotongzhiEntity>().eq("id", id));
        return R.ok().put("data", jieguotongzhi);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        JieguotongzhiEntity jieguotongzhi = jieguotongzhiService.selectById(id);
		jieguotongzhi = jieguotongzhiService.selectView(new EntityWrapper<JieguotongzhiEntity>().eq("id", id));
        return R.ok().put("data", jieguotongzhi);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody JieguotongzhiEntity jieguotongzhi, HttpServletRequest request){
    	jieguotongzhi.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(jieguotongzhi);
        jieguotongzhiService.insert(jieguotongzhi);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody JieguotongzhiEntity jieguotongzhi, HttpServletRequest request){
    	jieguotongzhi.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(jieguotongzhi);
        jieguotongzhiService.insert(jieguotongzhi);
        return R.ok();
    }



    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody JieguotongzhiEntity jieguotongzhi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(jieguotongzhi);
        jieguotongzhiService.updateById(jieguotongzhi);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        jieguotongzhiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	








}
