package com.wslab.applicabilityevaluation.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.wslab.applicabilityevaluation.model.po.PropellerNew;
import com.wslab.applicabilityevaluation.service.PropellerNewService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import lombok.RequiredArgsConstructor;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 螺旋桨 Controller
 */
@RestController
@RequestMapping("/api/propeller-news")
@RequiredArgsConstructor
public class PropellerNewController {

    private static final Logger logger = LoggerFactory.getLogger(PropellerNewController.class);
    private final PropellerNewService propellerNewService;

    /**
     * 查询所有螺旋桨（支持分页）
     *
     * @param page     当前页码（默认 1）
     * @param pageSize 每页大小（默认 20）
     * @return 分页后的螺旋桨列表
     */
    @Operation(summary = "查询所有螺旋桨（支持分页）", description = "获取所有螺旋桨的分页列表。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取螺旋桨列表"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping
    public ResponseEntity<Page<PropellerNew>> getAllPropellerNews(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "20") Integer pageSize) {
        logger.info("Fetching PropellerNews - Page: {}, PageSize: {}", page, pageSize);
        Page<PropellerNew> propellerNewPage = propellerNewService.page(
                new Page<>(page, pageSize),
                new QueryWrapper<>()
        );
        return new ResponseEntity<>(propellerNewPage, HttpStatus.OK);
    }

    /**
     * 根据 ID 查询螺旋桨详情
     *
     * @param id 螺旋桨的 ID
     * @return 螺旋桨对象
     */
    @Operation(summary = "根据 ID 查询螺旋桨详情", description = "根据提供的 ID 获取特定的螺旋桨详情。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取螺旋桨详情"),
            @ApiResponse(responseCode = "404", description = "未找到指定的螺旋桨"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping("/{id}")
    public ResponseEntity<PropellerNew> getPropellerNewById(@PathVariable Long id) {
        logger.info("Fetching PropellerNew with ID: {}", id);
        PropellerNew propellerNew = propellerNewService.getById(id);
        if (propellerNew != null) {
            return new ResponseEntity<>(propellerNew, HttpStatus.OK);
        } else {
            logger.warn("PropellerNew with ID {} not found", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 添加新的单条螺旋桨
     *
     * @param propellerNew 新的 PropellerNew 对象
     * @return 创建成功的对象
     */
    @Operation(summary = "添加新的单条螺旋桨", description = "创建一条新的螺旋桨记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "201", description = "成功创建螺旋桨"),
            @ApiResponse(responseCode = "400", description = "请求体无效"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @PostMapping("/single")
    public ResponseEntity<PropellerNew> createSinglePropellerNew(
            @Validated @RequestBody PropellerNew propellerNew) {
        logger.info("Creating PropellerNew: {}", propellerNew);
        boolean saved = propellerNewService.save(propellerNew);
        if (saved) {
            logger.info("Successfully created PropellerNew with ID: {}", propellerNew.getId());
            return new ResponseEntity<>(propellerNew, HttpStatus.CREATED);
        } else {
            logger.error("Failed to create PropellerNew: {}", propellerNew);
            return new ResponseEntity<>(HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 批量添加螺旋桨
     *
     * @param propellerNews 要添加的 PropellerNew 对象列表
     * @return 添加成功的数量
     */
    @Operation(summary = "批量添加螺旋桨", description = "一次性创建多条螺旋桨记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "201", description = "成功批量创建螺旋桨"),
            @ApiResponse(responseCode = "400", description = "请求体为空或无数据"),
            @ApiResponse(responseCode = "500", description = "批量添加失败")
    })
    @PostMapping("/batch")
    public ResponseEntity<String> createBatchPropellerNews(
            @Validated @RequestBody List<PropellerNew> propellerNews) {
        logger.info("Batch creating PropellerNews. Count: {}", propellerNews.size());
        if (propellerNews == null || propellerNews.isEmpty()) {
            logger.warn("Batch create request contains no data");
            return new ResponseEntity<>("请求体为空或无数据", HttpStatus.BAD_REQUEST);
        }
        boolean saved = propellerNewService.saveBatchPropellerNews(propellerNews);
        if (saved) {
            logger.info("Successfully batch created {} PropellerNews", propellerNews.size());
            return new ResponseEntity<>("批量添加成功", HttpStatus.CREATED);
        } else {
            logger.error("Failed to batch create PropellerNews");
            return new ResponseEntity<>("批量添加失败", HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 根据 ID 更新螺旋桨
     *
     * @param id           螺旋桨的 ID
     * @param propellerNew 更新后的 PropellerNew 对象
     * @return 更新后的 PropellerNew 对象
     */
    @Operation(summary = "根据 ID 更新螺旋桨", description = "根据提供的 ID 更新特定的螺旋桨记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功更新螺旋桨"),
            @ApiResponse(responseCode = "400", description = "请求体无效"),
            @ApiResponse(responseCode = "404", description = "未找到指定的螺旋桨"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @PutMapping("/{id}")
    public ResponseEntity<PropellerNew> updatePropellerNew(
            @PathVariable Integer id,
            @Validated @RequestBody PropellerNew propellerNew) {
        logger.info("Updating PropellerNew with ID: {}", id);
        propellerNew.setId(id); // 确保 ID 一致
        boolean updated = propellerNewService.updateById(propellerNew);
        if (updated) {
            PropellerNew updatedPropellerNew = propellerNewService.getById(id);
            logger.info("Successfully updated PropellerNew with ID: {}", id);
            return new ResponseEntity<>(updatedPropellerNew, HttpStatus.OK);
        } else {
            logger.warn("Failed to update PropellerNew with ID: {}. Not found.", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 根据 ID 删除螺旋桨
     *
     * @param id 螺旋桨的 ID
     * @return 无内容
     */
    @Operation(summary = "根据 ID 删除螺旋桨", description = "根据提供的 ID 删除特定的螺旋桨记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "204", description = "成功删除螺旋桨"),
            @ApiResponse(responseCode = "404", description = "未找到指定的螺旋桨"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deletePropellerNew(@PathVariable Long id) {
        logger.info("Deleting PropellerNew with ID: {}", id);
        boolean removed = propellerNewService.removeById(id);
        if (removed) {
            logger.info("Successfully deleted PropellerNew with ID: {}", id);
            return new ResponseEntity<>(HttpStatus.NO_CONTENT);
        } else {
            logger.warn("Failed to delete PropellerNew with ID: {}. Not found.", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 查询所有螺旋桨（不分页）
     *
     * @return 所有螺旋桨列表
     */
    @Operation(summary = "查询所有螺旋桨（不分页）", description = "获取所有螺旋桨的完整列表，不进行分页。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取螺旋桨列表"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping("/all")
    public ResponseEntity<List<PropellerNew>> getAllPropellerNewsNoPagination() {
        logger.info("Fetching all PropellerNews without pagination");
        List<PropellerNew> propellerNews = propellerNewService.list();
        return new ResponseEntity<>(propellerNews, HttpStatus.OK);
    }
}
