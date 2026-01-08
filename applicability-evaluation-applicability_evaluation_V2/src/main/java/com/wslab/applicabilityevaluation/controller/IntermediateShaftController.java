package com.wslab.applicabilityevaluation.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.wslab.applicabilityevaluation.model.po.IntermediateShaft;
import com.wslab.applicabilityevaluation.service.IntermediateShaftService;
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
 * 中间轴 Controller
 */
@RestController
@RequestMapping("/api/intermediate-shafts")
@RequiredArgsConstructor
public class IntermediateShaftController {

    private static final Logger logger = LoggerFactory.getLogger(IntermediateShaftController.class);
    private final IntermediateShaftService intermediateShaftService;

    /**
     * 查询所有中间轴（支持分页）
     *
     * @param page     当前页码（默认 1）
     * @param pageSize 每页大小（默认 20）
     * @return 分页后的中间轴列表
     */
    @Operation(summary = "查询所有中间轴（支持分页）", description = "获取所有中间轴的分页列表。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取中间轴列表"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping
    public ResponseEntity<Page<IntermediateShaft>> getAllIntermediateShafts(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "20") Integer pageSize) {
        logger.info("Fetching IntermediateShafts - Page: {}, PageSize: {}", page, pageSize);
        Page<IntermediateShaft> intermediateShaftPage = intermediateShaftService.page(
                new Page<>(page, pageSize),
                new QueryWrapper<>()
        );
        return new ResponseEntity<>(intermediateShaftPage, HttpStatus.OK);
    }

    /**
     * 根据 ID 查询中间轴详情
     *
     * @param id 中间轴的 ID
     * @return 中间轴对象
     */
    @Operation(summary = "根据 ID 查询中间轴详情", description = "根据提供的 ID 获取特定的中间轴详情。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取中间轴详情"),
            @ApiResponse(responseCode = "404", description = "未找到指定的中间轴"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping("/{id}")
    public ResponseEntity<IntermediateShaft> getIntermediateShaftById(@PathVariable Long id) {
        logger.info("Fetching IntermediateShaft with ID: {}", id);
        IntermediateShaft intermediateShaft = intermediateShaftService.getById(id);
        if (intermediateShaft != null) {
            return new ResponseEntity<>(intermediateShaft, HttpStatus.OK);
        } else {
            logger.warn("IntermediateShaft with ID {} not found", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 添加新的单条中间轴
     *
     * @param intermediateShaft 新的 IntermediateShaft 对象
     * @return 创建成功的对象
     */
    @Operation(summary = "添加新的单条中间轴", description = "创建一条新的中间轴记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "201", description = "成功创建中间轴"),
            @ApiResponse(responseCode = "400", description = "请求体无效"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @PostMapping("/single")
    public ResponseEntity<IntermediateShaft> createSingleIntermediateShaft(
            @Validated @RequestBody IntermediateShaft intermediateShaft) {
        logger.info("Creating IntermediateShaft: {}", intermediateShaft);
        boolean saved = intermediateShaftService.save(intermediateShaft);
        if (saved) {
            logger.info("Successfully created IntermediateShaft with ID: {}", intermediateShaft.getId());
            return new ResponseEntity<>(intermediateShaft, HttpStatus.CREATED);
        } else {
            logger.error("Failed to create IntermediateShaft: {}", intermediateShaft);
            return new ResponseEntity<>(HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 批量添加中间轴
     *
     * @param intermediateShafts 要添加的 IntermediateShaft 对象列表
     * @return 添加成功的数量
     */
    @Operation(summary = "批量添加中间轴", description = "一次性创建多条中间轴记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "201", description = "成功批量创建中间轴"),
            @ApiResponse(responseCode = "400", description = "请求体为空或无数据"),
            @ApiResponse(responseCode = "500", description = "批量添加失败")
    })
    @PostMapping("/batch")
    public ResponseEntity<String> createBatchIntermediateShafts(
            @Validated @RequestBody List<IntermediateShaft> intermediateShafts) {
        logger.info("Batch creating IntermediateShafts. Count: {}", intermediateShafts.size());
        if (intermediateShafts == null || intermediateShafts.isEmpty()) {
            logger.warn("Batch create request contains no data");
            return new ResponseEntity<>("请求体为空或无数据", HttpStatus.BAD_REQUEST);
        }
        boolean saved = intermediateShaftService.saveBatchIntermediateShafts(intermediateShafts);
        if (saved) {
            logger.info("Successfully batch created {} IntermediateShafts", intermediateShafts.size());
            return new ResponseEntity<>("批量添加成功", HttpStatus.CREATED);
        } else {
            logger.error("Failed to batch create IntermediateShafts");
            return new ResponseEntity<>("批量添加失败", HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 根据 ID 更新中间轴
     *
     * @param id              中间轴的 ID
     * @param intermediateShaft 更新后的 IntermediateShaft 对象
     * @return 更新后的 IntermediateShaft 对象
     */
    @Operation(summary = "根据 ID 更新中间轴", description = "根据提供的 ID 更新特定的中间轴记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功更新中间轴"),
            @ApiResponse(responseCode = "400", description = "请求体无效"),
            @ApiResponse(responseCode = "404", description = "未找到指定的中间轴"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @PutMapping("/{id}")
    public ResponseEntity<IntermediateShaft> updateIntermediateShaft(
            @PathVariable Integer id,
            @Validated @RequestBody IntermediateShaft intermediateShaft) {
        logger.info("Updating IntermediateShaft with ID: {}", id);
        intermediateShaft.setId(id); // 确保 ID 一致
        boolean updated = intermediateShaftService.updateById(intermediateShaft);
        if (updated) {
            IntermediateShaft updatedIntermediateShaft = intermediateShaftService.getById(id);
            logger.info("Successfully updated IntermediateShaft with ID: {}", id);
            return new ResponseEntity<>(updatedIntermediateShaft, HttpStatus.OK);
        } else {
            logger.warn("Failed to update IntermediateShaft with ID: {}. Not found.", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 根据 ID 删除中间轴
     *
     * @param id 中间轴的 ID
     * @return 无内容
     */
    @Operation(summary = "根据 ID 删除中间轴", description = "根据提供的 ID 删除特定的中间轴记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "204", description = "成功删除中间轴"),
            @ApiResponse(responseCode = "404", description = "未找到指定的中间轴"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteIntermediateShaft(@PathVariable Long id) {
        logger.info("Deleting IntermediateShaft with ID: {}", id);
        boolean removed = intermediateShaftService.removeById(id);
        if (removed) {
            logger.info("Successfully deleted IntermediateShaft with ID: {}", id);
            return new ResponseEntity<>(HttpStatus.NO_CONTENT);
        } else {
            logger.warn("Failed to delete IntermediateShaft with ID: {}. Not found.", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 查询所有中间轴（不分页）
     *
     * @return 所有中间轴列表
     */
    @Operation(summary = "查询所有中间轴（不分页）", description = "获取所有中间轴的完整列表，不进行分页。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取中间轴列表"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping("/all")
    public ResponseEntity<List<IntermediateShaft>> getAllIntermediateShaftsNoPagination() {
        logger.info("Fetching all IntermediateShafts without pagination");
        List<IntermediateShaft> intermediateShafts = intermediateShaftService.list();
        return new ResponseEntity<>(intermediateShafts, HttpStatus.OK);
    }
}
