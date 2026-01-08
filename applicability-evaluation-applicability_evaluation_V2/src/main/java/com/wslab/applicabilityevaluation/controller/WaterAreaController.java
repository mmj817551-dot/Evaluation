package com.wslab.applicabilityevaluation.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.wslab.applicabilityevaluation.model.po.WaterArea;
import com.wslab.applicabilityevaluation.service.WaterAreaService;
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
 * 水域 Controller
 */
@RestController
@RequestMapping("/api/water-areas")
@RequiredArgsConstructor
public class WaterAreaController {

    private static final Logger logger = LoggerFactory.getLogger(WaterAreaController.class);
    private final WaterAreaService waterAreaService;

    /**
     * 查询所有水域（支持分页）
     *
     * @param page     当前页码（默认 1）
     * @param pageSize 每页大小（默认 20）
     * @return 分页后的水域列表
     */
    @Operation(summary = "查询所有水域（支持分页）", description = "获取所有水域的分页列表。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取水域列表"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping
    public ResponseEntity<Page<WaterArea>> getAllWaterAreas(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "20") Integer pageSize) {
        logger.info("Fetching WaterAreas - Page: {}, PageSize: {}", page, pageSize);
        Page<WaterArea> waterAreaPage = waterAreaService.page(
                new Page<>(page, pageSize),
                new QueryWrapper<>()
        );
        return new ResponseEntity<>(waterAreaPage, HttpStatus.OK);
    }

    /**
     * 根据 ID 查询水域详情
     *
     * @param id 水域的 ID
     * @return 水域对象
     */
    @Operation(summary = "根据 ID 查询水域详情", description = "根据提供的 ID 获取特定的水域详情。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取水域详情"),
            @ApiResponse(responseCode = "404", description = "未找到指定的水域"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping("/{id}")
    public ResponseEntity<WaterArea> getWaterAreaById(@PathVariable Long id) {
        logger.info("Fetching WaterArea with ID: {}", id);
        WaterArea waterArea = waterAreaService.getById(id);
        if (waterArea != null) {
            return new ResponseEntity<>(waterArea, HttpStatus.OK);
        } else {
            logger.warn("WaterArea with ID {} not found", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 添加新的单条水域
     *
     * @param waterArea 新的 WaterArea 对象
     * @return 创建成功的对象
     */
    @Operation(summary = "添加新的单条水域", description = "创建一条新的水域记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "201", description = "成功创建水域"),
            @ApiResponse(responseCode = "400", description = "请求体无效"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @PostMapping("/single")
    public ResponseEntity<WaterArea> createSingleWaterArea(
            @Validated @RequestBody WaterArea waterArea) {
        logger.info("Creating WaterArea: {}", waterArea);
        boolean saved = waterAreaService.save(waterArea);
        if (saved) {
            logger.info("Successfully created WaterArea with ID: {}", waterArea.getId());
            return new ResponseEntity<>(waterArea, HttpStatus.CREATED);
        } else {
            logger.error("Failed to create WaterArea: {}", waterArea);
            return new ResponseEntity<>(HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 批量添加水域
     *
     * @param waterAreas 要添加的 WaterArea 对象列表
     * @return 添加成功的数量
     */
    @Operation(summary = "批量添加水域", description = "一次性创建多条水域记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "201", description = "成功批量创建水域"),
            @ApiResponse(responseCode = "400", description = "请求体为空或无数据"),
            @ApiResponse(responseCode = "500", description = "批量添加失败")
    })
    @PostMapping("/batch")
    public ResponseEntity<String> createBatchWaterAreas(
            @Validated @RequestBody List<WaterArea> waterAreas) {
        logger.info("Batch creating WaterAreas. Count: {}", waterAreas.size());
        if (waterAreas == null || waterAreas.isEmpty()) {
            logger.warn("Batch create request contains no data");
            return new ResponseEntity<>("请求体为空或无数据", HttpStatus.BAD_REQUEST);
        }
        boolean saved = waterAreaService.saveBatchWaterAreas(waterAreas);
        if (saved) {
            logger.info("Successfully batch created {} WaterAreas", waterAreas.size());
            return new ResponseEntity<>("批量添加成功", HttpStatus.CREATED);
        } else {
            logger.error("Failed to batch create WaterAreas");
            return new ResponseEntity<>("批量添加失败", HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 根据 ID 更新水域
     *
     * @param id        水域的 ID
     * @param waterArea 更新后的 WaterArea 对象
     * @return 更新后的 WaterArea 对象
     */
    @Operation(summary = "根据 ID 更新水域", description = "根据提供的 ID 更新特定的水域记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功更新水域"),
            @ApiResponse(responseCode = "400", description = "请求体无效"),
            @ApiResponse(responseCode = "404", description = "未找到指定的水域"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @PutMapping("/{id}")
    public ResponseEntity<WaterArea> updateWaterArea(
            @PathVariable Integer id,
            @Validated @RequestBody WaterArea waterArea) {
        logger.info("Updating WaterArea with ID: {}", id);
        waterArea.setId(id); // 确保 ID 一致
        boolean updated = waterAreaService.updateById(waterArea);
        if (updated) {
            WaterArea updatedWaterArea = waterAreaService.getById(id);
            logger.info("Successfully updated WaterArea with ID: {}", id);
            return new ResponseEntity<>(updatedWaterArea, HttpStatus.OK);
        } else {
            logger.warn("Failed to update WaterArea with ID: {}. Not found.", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 根据 ID 删除水域
     *
     * @param id 水域的 ID
     * @return 无内容
     */
    @Operation(summary = "根据 ID 删除水域", description = "根据提供的 ID 删除特定的水域记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "204", description = "成功删除水域"),
            @ApiResponse(responseCode = "404", description = "未找到指定的水域"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteWaterArea(@PathVariable Long id) {
        logger.info("Deleting WaterArea with ID: {}", id);
        boolean removed = waterAreaService.removeById(id);
        if (removed) {
            logger.info("Successfully deleted WaterArea with ID: {}", id);
            return new ResponseEntity<>(HttpStatus.NO_CONTENT);
        } else {
            logger.warn("Failed to delete WaterArea with ID: {}. Not found.", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 查询所有水域（不分页）
     *
     * @return 所有水域列表
     */
    @Operation(summary = "查询所有水域（不分页）", description = "获取所有水域的完整列表，不进行分页。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取水域列表"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping("/all")
    public ResponseEntity<List<WaterArea>> getAllWaterAreasNoPagination() {
        logger.info("Fetching all WaterAreas without pagination");
        List<WaterArea> waterAreas = waterAreaService.list();
        return new ResponseEntity<>(waterAreas, HttpStatus.OK);
    }
}
