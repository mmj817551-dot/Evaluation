package com.wslab.applicabilityevaluation.mapper;

import com.wslab.applicabilityevaluation.model.po.User;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
* @author zaq1115
* @description 针对表【user(用户)】的数据库操作Mapper
* @createDate 2024-11-15 10:39:10
* @Entity com.wslab.applicabilityevaluation.model.po.User
*/
@Mapper
public interface UserMapper extends BaseMapper<User> {

}




