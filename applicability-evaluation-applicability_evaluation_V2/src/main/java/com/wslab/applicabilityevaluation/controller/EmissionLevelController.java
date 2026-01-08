package com.wslab.applicabilityevaluation.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.wslab.applicabilityevaluation.model.po.EmissionLevel;
import com.wslab.applicabilityevaluation.service.EmissionLevelService;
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
 * 排放等级表 Controller
 */
@RestController
@RequestMapping("/api/emission-level")
@RequiredArgsConstructor
public class EmissionLevelController {

    private static final Logger logger = LoggerFactory.getLogger(EmissionLevelController.class);
    private final EmissionLevelService emissionLevelService;

    /**
     * 查询所有排放等级（支持分页）
     *
     * @param page     当前页码（默认 1）
     * @param pageSize 每页大小（默认 20）
     * @return 分页后的排放等级列表
     */
    @Operation(summary = "查询所有排放等级（支持分页）", description = "获取所有排放等级的分页列表。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取排放等级列表"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping
    public ResponseEntity<Page<EmissionLevel>> getAllEmissionLevels(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "20") Integer pageSize) {
        Page<EmissionLevel> emissionLevelPage = emissionLevelService.page(
                new Page<>(page, pageSize),
                new QueryWrapper<>()
        );
        return new ResponseEntity<>(emissionLevelPage, HttpStatus.OK);
    }

    /**
     * 根据 ID 查询排放等级详情
     *
     * @param id 排放等级的 ID
     * @return 排放等级对象
     */
    @Operation(summary = "根据 ID 查询排放等级详情", description = "根据提供的 ID 获取特定的排放等级详情。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取排放等级详情"),
            @ApiResponse(responseCode = "404", description = "未找到指定的排放等级"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping("/{id}")
    public ResponseEntity<EmissionLevel> getEmissionLevelById(@PathVariable Long id) {
        EmissionLevel emissionLevel = emissionLevelService.getById(id);
        if (emissionLevel != null) {
            return new ResponseEntity<>(emissionLevel, HttpStatus.OK);
        } else {
            logger.warn("EmissionLevel with ID {} not found", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 添加新的单条排放等级
     *
     * @param emissionLevel 新的 EmissionLevel 对象
     * @return 创建成功的对象
     */
    @Operation(summary = "添加新的单条排放等级", description = "创建一条新的排放等级记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "201", description = "成功创建排放等级"),
            @ApiResponse(responseCode = "400", description = "请求体无效"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @PostMapping("/single")
    public ResponseEntity<EmissionLevel> createSingleEmissionLevel(
            @Validated @RequestBody EmissionLevel emissionLevel) {
        logger.info("Creating EmissionLevel: {}", emissionLevel);
        boolean saved = emissionLevelService.save(emissionLevel);
        if (saved) {
            logger.info("Successfully created EmissionLevel with ID: {}", emissionLevel.getId());
            return new ResponseEntity<>(emissionLevel, HttpStatus.CREATED);
        } else {
            logger.error("Failed to create EmissionLevel: {}", emissionLevel);
            return new ResponseEntity<>(HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 批量添加排放等级
     *
     * @param emissionLevels 要添加的 EmissionLevel 对象列表
     * @return 添加成功的数量
     */
    @Operation(summary = "批量添加排放等级", description = "一次性创建多条排放等级记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "201", description = "成功批量创建排放等级"),
            @ApiResponse(responseCode = "400", description = "请求体为空或无数据"),
            @ApiResponse(responseCode = "500", description = "批量添加失败")
    })
    @PostMapping("/batch")
    public ResponseEntity<String> createBatchEmissionLevels(
            @Validated @RequestBody List<EmissionLevel> emissionLevels) {
        logger.info("Batch creating EmissionLevels. Count: {}", emissionLevels.size());
        if (emissionLevels == null || emissionLevels.isEmpty()) {
            logger.warn("Batch create request contains no data");
            return new ResponseEntity<>("请求体为空或无数据", HttpStatus.BAD_REQUEST);
        }
        boolean saved = emissionLevelService.saveBatchEmissionLevels(emissionLevels);
        if (saved) {
            logger.info("Successfully batch created {} EmissionLevels", emissionLevels.size());
            return new ResponseEntity<>("批量添加成功", HttpStatus.CREATED);
        } else {
            logger.error("Failed to batch create EmissionLevels");
            return new ResponseEntity<>("批量添加失败", HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 根据 ID 更新排放等级
     *
     * @param id            排放等级的 ID
     * @param emissionLevel 更新后的 EmissionLevel 对象
     * @return 更新后的 EmissionLevel 对象
     */
    @Operation(summary = "根据 ID 更新排放等级", description = "根据提供的 ID 更新特定的排放等级记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功更新排放等级"),
            @ApiResponse(responseCode = "400", description = "请求体无效"),
            @ApiResponse(responseCode = "404", description = "未找到指定的排放等级"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @PutMapping("/{id}")
    public ResponseEntity<EmissionLevel> updateEmissionLevel(
            @PathVariable Integer id,
            @Validated @RequestBody EmissionLevel emissionLevel) {
        logger.info("Updating EmissionLevel with ID: {}", id);
        emissionLevel.setId(id); // 确保 ID 一致
        boolean updated = emissionLevelService.updateById(emissionLevel);
        if (updated) {
            EmissionLevel updatedEmissionLevel = emissionLevelService.getById(id);
            logger.info("Successfully updated EmissionLevel with ID: {}", id);
            return new ResponseEntity<>(updatedEmissionLevel, HttpStatus.OK);
        } else {
            logger.warn("Failed to update EmissionLevel with ID: {}. Not found.", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 根据 ID 删除排放等级
     *
     * @param id 排放等级的 ID
     * @return 无内容
     */
    @Operation(summary = "根据 ID 删除排放等级", description = "根据提供的 ID 删除特定的排放等级记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "204", description = "成功删除排放等级"),
            @ApiResponse(responseCode = "404", description = "未找到指定的排放等级"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteEmissionLevel(@PathVariable Long id) {
        logger.info("Deleting EmissionLevel with ID: {}", id);
        boolean removed = emissionLevelService.removeById(id);
        if (removed) {
            logger.info("Successfully deleted EmissionLevel with ID: {}", id);
            return new ResponseEntity<>(HttpStatus.NO_CONTENT);
        } else {
            logger.warn("Failed to delete EmissionLevel with ID: {}. Not found.", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 查询所有排放等级（不分页）
     *
     * @return 所有排放等级列表
     */
    @Operation(summary = "查询所有排放等级（不分页）", description = "获取所有排放等级的完整列表，不进行分页。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取排放等级列表"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping("/all")
    public ResponseEntity<List<EmissionLevel>> getAllEmissionLevelsNoPagination() {
        logger.info("Fetching all EmissionLevels without pagination");
        List<EmissionLevel> emissionLevels = emissionLevelService.list();
        return new ResponseEntity<>(emissionLevels, HttpStatus.OK);
    }
}
