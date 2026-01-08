package com.wslab.applicabilityevaluation.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.wslab.applicabilityevaluation.model.po.GrankShaft;
import com.wslab.applicabilityevaluation.service.GrankShaftService;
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
 * 传动轴 Controller
 */
@RestController
@RequestMapping("/api/grank-shafts")
@RequiredArgsConstructor
public class GrankShaftController {

    private static final Logger logger = LoggerFactory.getLogger(GrankShaftController.class);
    private final GrankShaftService grankShaftService;

    /**
     * 查询所有传动轴（支持分页）
     *
     * @param page     当前页码（默认 1）
     * @param pageSize 每页大小（默认 20）
     * @return 分页后的传动轴列表
     */
    @Operation(summary = "查询所有传动轴（支持分页）", description = "获取所有传动轴的分页列表。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取传动轴列表"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping
    public ResponseEntity<Page<GrankShaft>> getAllGrankShafts(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "20") Integer pageSize) {
        logger.info("Fetching GrankShafts - Page: {}, PageSize: {}", page, pageSize);
        Page<GrankShaft> grankShaftPage = grankShaftService.page(
                new Page<>(page, pageSize),
                new QueryWrapper<>()
        );
        return new ResponseEntity<>(grankShaftPage, HttpStatus.OK);
    }

    /**
     * 根据 ID 查询传动轴详情
     *
     * @param id 传动轴的 ID
     * @return 传动轴对象
     */
    @Operation(summary = "根据 ID 查询传动轴详情", description = "根据提供的 ID 获取特定的传动轴详情。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取传动轴详情"),
            @ApiResponse(responseCode = "404", description = "未找到指定的传动轴"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping("/{id}")
    public ResponseEntity<GrankShaft> getGrankShaftById(@PathVariable Long id) {
        logger.info("Fetching GrankShaft with ID: {}", id);
        GrankShaft grankShaft = grankShaftService.getById(id);
        if (grankShaft != null) {
            return new ResponseEntity<>(grankShaft, HttpStatus.OK);
        } else {
            logger.warn("GrankShaft with ID {} not found", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 添加新的单条传动轴
     *
     * @param grankShaft 新的 GrankShaft 对象
     * @return 创建成功的对象
     */
    @Operation(summary = "添加新的单条传动轴", description = "创建一条新的传动轴记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "201", description = "成功创建传动轴"),
            @ApiResponse(responseCode = "400", description = "请求体无效"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @PostMapping("/single")
    public ResponseEntity<GrankShaft> createSingleGrankShaft(
            @Validated @RequestBody GrankShaft grankShaft) {
        logger.info("Creating GrankShaft: {}", grankShaft);
        boolean saved = grankShaftService.save(grankShaft);
        if (saved) {
            logger.info("Successfully created GrankShaft with ID: {}", grankShaft.getId());
            return new ResponseEntity<>(grankShaft, HttpStatus.CREATED);
        } else {
            logger.error("Failed to create GrankShaft: {}", grankShaft);
            return new ResponseEntity<>(HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 批量添加传动轴
     *
     * @param grankShafts 要添加的 GrankShaft 对象列表
     * @return 添加成功的数量
     */
    @Operation(summary = "批量添加传动轴", description = "一次性创建多条传动轴记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "201", description = "成功批量创建传动轴"),
            @ApiResponse(responseCode = "400", description = "请求体为空或无数据"),
            @ApiResponse(responseCode = "500", description = "批量添加失败")
    })
    @PostMapping("/batch")
    public ResponseEntity<String> createBatchGrankShafts(
            @Validated @RequestBody List<GrankShaft> grankShafts) {
        logger.info("Batch creating GrankShafts. Count: {}", grankShafts.size());
        if (grankShafts == null || grankShafts.isEmpty()) {
            logger.warn("Batch create request contains no data");
            return new ResponseEntity<>("请求体为空或无数据", HttpStatus.BAD_REQUEST);
        }
        boolean saved = grankShaftService.saveBatchGrankShafts(grankShafts);
        if (saved) {
            logger.info("Successfully batch created {} GrankShafts", grankShafts.size());
            return new ResponseEntity<>("批量添加成功", HttpStatus.CREATED);
        } else {
            logger.error("Failed to batch create GrankShafts");
            return new ResponseEntity<>("批量添加失败", HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 根据 ID 更新传动轴
     *
     * @param id         传动轴的 ID
     * @param grankShaft 更新后的 GrankShaft 对象
     * @return 更新后的 GrankShaft 对象
     */
    @Operation(summary = "根据 ID 更新传动轴", description = "根据提供的 ID 更新特定的传动轴记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功更新传动轴"),
            @ApiResponse(responseCode = "400", description = "请求体无效"),
            @ApiResponse(responseCode = "404", description = "未找到指定的传动轴"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @PutMapping("/{id}")
    public ResponseEntity<GrankShaft> updateGrankShaft(
            @PathVariable Integer id,
            @Validated @RequestBody GrankShaft grankShaft) {
        logger.info("Updating GrankShaft with ID: {}", id);
        grankShaft.setId(id); // 确保 ID 一致
        boolean updated = grankShaftService.updateById(grankShaft);
        if (updated) {
            GrankShaft updatedGrankShaft = grankShaftService.getById(id);
            logger.info("Successfully updated GrankShaft with ID: {}", id);
            return new ResponseEntity<>(updatedGrankShaft, HttpStatus.OK);
        } else {
            logger.warn("Failed to update GrankShaft with ID: {}. Not found.", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 根据 ID 删除传动轴
     *
     * @param id 传动轴的 ID
     * @return 无内容
     */
    @Operation(summary = "根据 ID 删除传动轴", description = "根据提供的 ID 删除特定的传动轴记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "204", description = "成功删除传动轴"),
            @ApiResponse(responseCode = "404", description = "未找到指定的传动轴"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteGrankShaft(@PathVariable Long id) {
        logger.info("Deleting GrankShaft with ID: {}", id);
        boolean removed = grankShaftService.removeById(id);
        if (removed) {
            logger.info("Successfully deleted GrankShaft with ID: {}", id);
            return new ResponseEntity<>(HttpStatus.NO_CONTENT);
        } else {
            logger.warn("Failed to delete GrankShaft with ID: {}. Not found.", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 查询所有传动轴（不分页）
     *
     * @return 所有传动轴列表
     */
    @Operation(summary = "查询所有传动轴（不分页）", description = "获取所有传动轴的完整列表，不进行分页。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取传动轴列表"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping("/all")
    public ResponseEntity<List<GrankShaft>> getAllGrankShaftsNoPagination() {
        logger.info("Fetching all GrankShafts without pagination");
        List<GrankShaft> grankShafts = grankShaftService.list();
        return new ResponseEntity<>(grankShafts, HttpStatus.OK);
    }
}
