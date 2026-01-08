package com.wslab.applicabilityevaluation.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.wslab.applicabilityevaluation.model.po.GearboxNew;
import com.wslab.applicabilityevaluation.service.GearboxNewService;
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
 * 齿轮箱 Controller
 */
@RestController
@RequestMapping("/api/gearbox-news")
@RequiredArgsConstructor
public class GearboxNewController {

    private static final Logger logger = LoggerFactory.getLogger(GearboxNewController.class);
    private final GearboxNewService gearboxNewService;

    /**
     * 查询所有齿轮箱（支持分页）
     *
     * @param page     当前页码（默认 1）
     * @param pageSize 每页大小（默认 20）
     * @return 分页后的齿轮箱列表
     */
    @Operation(summary = "查询所有齿轮箱（支持分页）", description = "获取所有齿轮箱的分页列表。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取齿轮箱列表"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping
    public ResponseEntity<Page<GearboxNew>> getAllGearboxNews(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "20") Integer pageSize) {
        logger.info("Fetching GearboxNews - Page: {}, PageSize: {}", page, pageSize);
        Page<GearboxNew> gearboxNewPage = gearboxNewService.page(
                new Page<>(page, pageSize),
                new QueryWrapper<>()
        );
        return new ResponseEntity<>(gearboxNewPage, HttpStatus.OK);
    }

    /**
     * 根据 ID 查询齿轮箱详情
     *
     * @param id 齿轮箱的 ID
     * @return 齿轮箱对象
     */
    @Operation(summary = "根据 ID 查询齿轮箱详情", description = "根据提供的 ID 获取特定的齿轮箱详情。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取齿轮箱详情"),
            @ApiResponse(responseCode = "404", description = "未找到指定的齿轮箱"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping("/{id}")
    public ResponseEntity<GearboxNew> getGearboxNewById(@PathVariable Long id) {
        logger.info("Fetching GearboxNew with ID: {}", id);
        GearboxNew gearboxNew = gearboxNewService.getById(id);
        if (gearboxNew != null) {
            return new ResponseEntity<>(gearboxNew, HttpStatus.OK);
        } else {
            logger.warn("GearboxNew with ID {} not found", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 添加新的单条齿轮箱
     *
     * @param gearboxNew 新的 GearboxNew 对象
     * @return 创建成功的对象
     */
    @Operation(summary = "添加新的单条齿轮箱", description = "创建一条新的齿轮箱记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "201", description = "成功创建齿轮箱"),
            @ApiResponse(responseCode = "400", description = "请求体无效"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @PostMapping("/single")
    public ResponseEntity<GearboxNew> createSingleGearboxNew(
            @Validated @RequestBody GearboxNew gearboxNew) {
        logger.info("Creating GearboxNew: {}", gearboxNew);
        boolean saved = gearboxNewService.save(gearboxNew);
        if (saved) {
            logger.info("Successfully created GearboxNew with ID: {}", gearboxNew.getId());
            return new ResponseEntity<>(gearboxNew, HttpStatus.CREATED);
        } else {
            logger.error("Failed to create GearboxNew: {}", gearboxNew);
            return new ResponseEntity<>(HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 批量添加齿轮箱
     *
     * @param gearboxNews 要添加的 GearboxNew 对象列表
     * @return 添加成功的数量
     */
    @Operation(summary = "批量添加齿轮箱", description = "一次性创建多条齿轮箱记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "201", description = "成功批量创建齿轮箱"),
            @ApiResponse(responseCode = "400", description = "请求体为空或无数据"),
            @ApiResponse(responseCode = "500", description = "批量添加失败")
    })
    @PostMapping("/batch")
    public ResponseEntity<String> createBatchGearboxNews(
            @Validated @RequestBody List<GearboxNew> gearboxNews) {
        logger.info("Batch creating GearboxNews. Count: {}", gearboxNews.size());
        if (gearboxNews == null || gearboxNews.isEmpty()) {
            logger.warn("Batch create request contains no data");
            return new ResponseEntity<>("请求体为空或无数据", HttpStatus.BAD_REQUEST);
        }
        boolean saved = gearboxNewService.saveBatchGearboxNews(gearboxNews);
        if (saved) {
            logger.info("Successfully batch created {} GearboxNews", gearboxNews.size());
            return new ResponseEntity<>("批量添加成功", HttpStatus.CREATED);
        } else {
            logger.error("Failed to batch create GearboxNews");
            return new ResponseEntity<>("批量添加失败", HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 根据 ID 更新齿轮箱
     *
     * @param id         齿轮箱的 ID
     * @param gearboxNew 更新后的 GearboxNew 对象
     * @return 更新后的 GearboxNew 对象
     */
    @Operation(summary = "根据 ID 更新齿轮箱", description = "根据提供的 ID 更新特定的齿轮箱记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功更新齿轮箱"),
            @ApiResponse(responseCode = "400", description = "请求体无效"),
            @ApiResponse(responseCode = "404", description = "未找到指定的齿轮箱"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @PutMapping("/{id}")
    public ResponseEntity<GearboxNew> updateGearboxNew(
            @PathVariable Integer id,
            @Validated @RequestBody GearboxNew gearboxNew) {
        logger.info("Updating GearboxNew with ID: {}", id);
        gearboxNew.setId(id); // 确保 ID 一致
        boolean updated = gearboxNewService.updateById(gearboxNew);
        if (updated) {
            GearboxNew updatedGearboxNew = gearboxNewService.getById(id);
            logger.info("Successfully updated GearboxNew with ID: {}", id);
            return new ResponseEntity<>(updatedGearboxNew, HttpStatus.OK);
        } else {
            logger.warn("Failed to update GearboxNew with ID: {}. Not found.", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 根据 ID 删除齿轮箱
     *
     * @param id 齿轮箱的 ID
     * @return 无内容
     */
    @Operation(summary = "根据 ID 删除齿轮箱", description = "根据提供的 ID 删除特定的齿轮箱记录。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "204", description = "成功删除齿轮箱"),
            @ApiResponse(responseCode = "404", description = "未找到指定的齿轮箱"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteGearboxNew(@PathVariable Long id) {
        logger.info("Deleting GearboxNew with ID: {}", id);
        boolean removed = gearboxNewService.removeById(id);
        if (removed) {
            logger.info("Successfully deleted GearboxNew with ID: {}", id);
            return new ResponseEntity<>(HttpStatus.NO_CONTENT);
        } else {
            logger.warn("Failed to delete GearboxNew with ID: {}. Not found.", id);
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 查询所有齿轮箱（不分页）
     *
     * @return 所有齿轮箱列表
     */
    @Operation(summary = "查询所有齿轮箱（不分页）", description = "获取所有齿轮箱的完整列表，不进行分页。")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "成功获取齿轮箱列表"),
            @ApiResponse(responseCode = "500", description = "服务器内部错误")
    })
    @GetMapping("/all")
    public ResponseEntity<List<GearboxNew>> getAllGearboxNewsNoPagination() {
        logger.info("Fetching all GearboxNews without pagination");
        List<GearboxNew> gearboxNews = gearboxNewService.list();
        return new ResponseEntity<>(gearboxNews, HttpStatus.OK);
    }
}
