package com.wslab.applicabilityevaluation.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.wslab.applicabilityevaluation.model.po.Harbour;
import com.wslab.applicabilityevaluation.service.HarbourService;
import io.swagger.models.auth.In;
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
 * 港口 Controller
 */
@RestController
@RequestMapping("/api/harbours")
@RequiredArgsConstructor
public class HarbourController {

    private static final Logger logger = LoggerFactory.getLogger(HarbourController.class);
    private final HarbourService harbourService;

    /**
     * 查询所有港口（支持分页）
     *
     * @param page     当前页码（默认 1）
     * @param pageSize 每页大小（默认 20）
     * @return 分页后的港口列表
     */
    @Operation(summary = "查询所有港口（支持分页）", description = "获取所有港口的分页列表。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取港口列表"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping
    public ResponseEntity<Page<Harbour>> getAllHarbours(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "20") Integer pageSize) {
        logger.info("Fetching Harbours - Page: {}, PageSize: {}", page, pageSize);
        Page<Harbour> harbourPage = harbourService.page(
                new Page<>(page, pageSize),
                new QueryWrapper<>()
        );
        return new ResponseEntity<>(harbourPage, HttpStatus.OK);
    }

    /**
     * 根据 ID 查询港口详情
     *
     * @param id 港口的 ID
     * @return 港口对象
     */
    @Operation(summary = "根据 ID 查询港口详情", description = "根据提供的 ID 获取特定的港口详情。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取港口详情"),
            @ApiResponse(responseCode = "404", description = "未找到指定的港口"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping("/{id}")
    public ResponseEntity<Harbour> getHarbourById(@PathVariable Long id) {
        logger.info("Fetching Harbour with ID: {}", id);
        Harbour harbour = harbourService.getById(id);
        if (harbour != null) {
            return new ResponseEntity<>(harbour, HttpStatus.OK);
        } else {
            logger.warn("Harbour with ID {} not found", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 添加新的单条港口
     *
     * @param harbour 新的 Harbour 对象
     * @return 创建成功的对象
     */
    @Operation(summary = "添加新的单条港口", description = "创建一条新的港口记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "201", description = "成功创建港口"),
            @ApiResponse(responseCode = "400", description = "请求体无效"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @PostMapping("/single")
    public ResponseEntity<Harbour> createSingleHarbour(
            @Validated @RequestBody Harbour harbour) {
        logger.info("Creating Harbour: {}", harbour);
        boolean saved = harbourService.save(harbour);
        if (saved) {
            logger.info("Successfully created Harbour with ID: {}", harbour.getId());
            return new ResponseEntity<>(harbour, HttpStatus.CREATED);
        } else {
            logger.error("Failed to create Harbour: {}", harbour);
            return new ResponseEntity<>(HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 批量添加港口
     *
     * @param harbours 要添加的 Harbour 对象列表
     * @return 添加成功的数量
     */
    @Operation(summary = "批量添加港口", description = "一次性创建多条港口记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "201", description = "成功批量创建港口"),
            @ApiResponse(responseCode = "400", description = "请求体为空或无数据"),
            @ApiResponse(responseCode = "500", description = "批量添加失败")
    })
    @PostMapping("/batch")
    public ResponseEntity<String> createBatchHarbours(
            @Validated @RequestBody List<Harbour> harbours) {
        logger.info("Batch creating Harbours. Count: {}", harbours.size());
        if (harbours == null || harbours.isEmpty()) {
            logger.warn("Batch create request contains no data");
            return new ResponseEntity<>("请求体为空或无数据", HttpStatus.BAD_REQUEST);
        }
        boolean saved = harbourService.saveBatchHarbours(harbours);
        if (saved) {
            logger.info("Successfully batch created {} Harbours", harbours.size());
            return new ResponseEntity<>("批量添加成功", HttpStatus.CREATED);
        } else {
            logger.error("Failed to batch create Harbours");
            return new ResponseEntity<>("批量添加失败", HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 根据 ID 更新港口
     *
     * @param id      港口的 ID
     * @param harbour 更新后的 Harbour 对象
     * @return 更新后的 Harbour 对象
     */
    @Operation(summary = "根据 ID 更新港口", description = "根据提供的 ID 更新特定的港口记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功更新港口"),
            @ApiResponse(responseCode = "400", description = "请求体无效"),
            @ApiResponse(responseCode = "404", description = "未找到指定的港口"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @PutMapping("/{id}")
    public ResponseEntity<Harbour> updateHarbour(
            @PathVariable Integer id,
            @Validated @RequestBody Harbour harbour) {
        logger.info("Updating Harbour with ID: {}", id);
        harbour.setId(id); // 确保 ID 一致
        boolean updated = harbourService.updateById(harbour);
        if (updated) {
            Harbour updatedHarbour = harbourService.getById(id);
            logger.info("Successfully updated Harbour with ID: {}", id);
            return new ResponseEntity<>(updatedHarbour, HttpStatus.OK);
        } else {
            logger.warn("Failed to update Harbour with ID: {}. Not found.", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 根据 ID 删除港口
     *
     * @param id 港口的 ID
     * @return 无内容
     */
    @Operation(summary = "根据 ID 删除港口", description = "根据提供的 ID 删除特定的港口记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "204", description = "成功删除港口"),
            @ApiResponse(responseCode = "404", description = "未找到指定的港口"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteHarbour(@PathVariable Long id) {
        logger.info("Deleting Harbour with ID: {}", id);
        boolean removed = harbourService.removeById(id);
        if (removed) {
            logger.info("Successfully deleted Harbour with ID: {}", id);
            return new ResponseEntity<>(HttpStatus.NO_CONTENT);
        } else {
            logger.warn("Failed to delete Harbour with ID: {}. Not found.", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 查询所有港口（不分页）
     *
     * @return 所有港口列表
     */
    @Operation(summary = "查询所有港口（不分页）", description = "获取所有港口的完整列表，不进行分页。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取港口列表"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping("/all")
    public ResponseEntity<List<Harbour>> getAllHarboursNoPagination() {
        logger.info("Fetching all Harbours without pagination");
        List<Harbour> harbours = harbourService.list();
        return new ResponseEntity<>(harbours, HttpStatus.OK);
    }
}
