package com.wslab.applicabilityevaluation.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.wslab.applicabilityevaluation.model.po.SternShaft;
import com.wslab.applicabilityevaluation.service.SternShaftService;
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
 * 船尾轴 Controller
 */
@RestController
@RequestMapping("/api/stern-shafts")
@RequiredArgsConstructor
public class SternShaftController {

    private static final Logger logger = LoggerFactory.getLogger(SternShaftController.class);
    private final SternShaftService sternShaftService;

    /**
     * 查询所有船尾轴（支持分页）
     *
     * @param page     当前页码（默认 1）
     * @param pageSize 每页大小（默认 20）
     * @return 分页后的船尾轴列表
     */
    @Operation(summary = "查询所有船尾轴（支持分页）", description = "获取所有船尾轴的分页列表。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取船尾轴列表"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping
    public ResponseEntity<Page<SternShaft>> getAllSternShafts(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "20") Integer pageSize) {
        logger.info("Fetching SternShafts - Page: {}, PageSize: {}", page, pageSize);
        Page<SternShaft> sternShaftPage = sternShaftService.page(
                new Page<>(page, pageSize),
                new QueryWrapper<>()
        );
        return new ResponseEntity<>(sternShaftPage, HttpStatus.OK);
    }

    /**
     * 根据 ID 查询船尾轴详情
     *
     * @param id 船尾轴的 ID
     * @return 船尾轴对象
     */
    @Operation(summary = "根据 ID 查询船尾轴详情", description = "根据提供的 ID 获取特定的船尾轴详情。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取船尾轴详情"),
            @ApiResponse(responseCode = "404", description = "未找到指定的船尾轴"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping("/{id}")
    public ResponseEntity<SternShaft> getSternShaftById(@PathVariable Long id) {
        logger.info("Fetching SternShaft with ID: {}", id);
        SternShaft sternShaft = sternShaftService.getById(id);
        if (sternShaft != null) {
            return new ResponseEntity<>(sternShaft, HttpStatus.OK);
        } else {
            logger.warn("SternShaft with ID {} not found", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 添加新的单条船尾轴
     *
     * @param sternShaft 新的 SternShaft 对象
     * @return 创建成功的对象
     */
    @Operation(summary = "添加新的单条船尾轴", description = "创建一条新的船尾轴记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "201", description = "成功创建船尾轴"),
            @ApiResponse(responseCode = "400", description = "请求体无效"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @PostMapping("/single")
    public ResponseEntity<SternShaft> createSingleSternShaft(
            @Validated @RequestBody SternShaft sternShaft) {
        logger.info("Creating SternShaft: {}", sternShaft);
        boolean saved = sternShaftService.save(sternShaft);
        if (saved) {
            logger.info("Successfully created SternShaft with ID: {}", sternShaft.getId());
            return new ResponseEntity<>(sternShaft, HttpStatus.CREATED);
        } else {
            logger.error("Failed to create SternShaft: {}", sternShaft);
            return new ResponseEntity<>(HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 批量添加船尾轴
     *
     * @param sternShafts 要添加的 SternShaft 对象列表
     * @return 添加成功的数量
     */
    @Operation(summary = "批量添加船尾轴", description = "一次性创建多条船尾轴记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "201", description = "成功批量创建船尾轴"),
            @ApiResponse(responseCode = "400", description = "请求体为空或无数据"),
            @ApiResponse(responseCode = "500", description = "批量添加失败")
    })
    @PostMapping("/batch")
    public ResponseEntity<String> createBatchSternShafts(
            @Validated @RequestBody List<SternShaft> sternShafts) {
        logger.info("Batch creating SternShafts. Count: {}", sternShafts.size());
        if (sternShafts == null || sternShafts.isEmpty()) {
            logger.warn("Batch create request contains no data");
            return new ResponseEntity<>("请求体为空或无数据", HttpStatus.BAD_REQUEST);
        }
        boolean saved = sternShaftService.saveBatchSternShafts(sternShafts);
        if (saved) {
            logger.info("Successfully batch created {} SternShafts", sternShafts.size());
            return new ResponseEntity<>("批量添加成功", HttpStatus.CREATED);
        } else {
            logger.error("Failed to batch create SternShafts");
            return new ResponseEntity<>("批量添加失败", HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 根据 ID 更新船尾轴
     *
     * @param id        船尾轴的 ID
     * @param sternShaft 更新后的 SternShaft 对象
     * @return 更新后的 SternShaft 对象
     */
    @Operation(summary = "根据 ID 更新船尾轴", description = "根据提供的 ID 更新特定的船尾轴记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功更新船尾轴"),
            @ApiResponse(responseCode = "400", description = "请求体无效"),
            @ApiResponse(responseCode = "404", description = "未找到指定的船尾轴"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @PutMapping("/{id}")
    public ResponseEntity<SternShaft> updateSternShaft(
            @PathVariable Integer id,
            @Validated @RequestBody SternShaft sternShaft) {
        logger.info("Updating SternShaft with ID: {}", id);
        sternShaft.setId(id); // 确保 ID 一致
        boolean updated = sternShaftService.updateById(sternShaft);
        if (updated) {
            SternShaft updatedSternShaft = sternShaftService.getById(id);
            logger.info("Successfully updated SternShaft with ID: {}", id);
            return new ResponseEntity<>(updatedSternShaft, HttpStatus.OK);
        } else {
            logger.warn("Failed to update SternShaft with ID: {}. Not found.", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 根据 ID 删除船尾轴
     *
     * @param id 船尾轴的 ID
     * @return 无内容
     */
    @Operation(summary = "根据 ID 删除船尾轴", description = "根据提供的 ID 删除特定的船尾轴记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "204", description = "成功删除船尾轴"),
            @ApiResponse(responseCode = "404", description = "未找到指定的船尾轴"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteSternShaft(@PathVariable Long id) {
        logger.info("Deleting SternShaft with ID: {}", id);
        boolean removed = sternShaftService.removeById(id);
        if (removed) {
            logger.info("Successfully deleted SternShaft with ID: {}", id);
            return new ResponseEntity<>(HttpStatus.NO_CONTENT);
        } else {
            logger.warn("Failed to delete SternShaft with ID: {}. Not found.", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 查询所有船尾轴（不分页）
     *
     * @return 所有船尾轴列表
     */
    @Operation(summary = "查询所有船尾轴（不分页）", description = "获取所有船尾轴的完整列表，不进行分页。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取船尾轴列表"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping("/all")
    public ResponseEntity<List<SternShaft>> getAllSternShaftsNoPagination() {
        logger.info("Fetching all SternShafts without pagination");
        List<SternShaft> sternShafts = sternShaftService.list();
        return new ResponseEntity<>(sternShafts, HttpStatus.OK);
    }
}
