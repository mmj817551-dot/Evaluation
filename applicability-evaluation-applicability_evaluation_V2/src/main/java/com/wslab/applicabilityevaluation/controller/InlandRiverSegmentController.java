package com.wslab.applicabilityevaluation.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.wslab.applicabilityevaluation.model.po.InlandRiverSegment;
import com.wslab.applicabilityevaluation.service.InlandRiverSegmentService;
import io.swagger.v3.oas.annotations.Operation;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 内河航段表Controller
 */
@RestController
@RequestMapping("/api/inland-river-segments")
@RequiredArgsConstructor
public class InlandRiverSegmentController {

    private final InlandRiverSegmentService inlandRiverSegmentService;

    /**
     * 查询表格所有信息（支持分页）
     *
     * @param page     当前页码（默认 1）
     * @param pageSize 每页大小（默认 20）
     * @return 分页后的 Inland River Segments 列表
     */
    @Operation(summary = "查询所有内河航段（支持分页）", description = "获取所有内河航段的分页列表。")
    @GetMapping
    public ResponseEntity<Page<InlandRiverSegment>> getAllInlandRiverSegments(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "20") Integer pageSize) {
        Page<InlandRiverSegment> segmentPage = inlandRiverSegmentService.page(
                new Page<>(page, pageSize),
                new QueryWrapper<>()
        );
        return new ResponseEntity<>(segmentPage, HttpStatus.OK);
    }

    /**
     * 根据 ID 查询 Inland River Segment 详情
     *
     * @param id InlandRiverSegment 的 ID
     * @return InlandRiverSegment 对象
     */
    @Operation(summary = "根据 ID 查询内河航段详情", description = "根据提供的 ID 获取特定的内河航段详情。")
    @GetMapping("/{id}")
    public ResponseEntity<InlandRiverSegment> getInlandRiverSegmentById(@PathVariable Long id) {
        InlandRiverSegment segment = inlandRiverSegmentService.getById(id);
        if (segment != null) {
            return new ResponseEntity<>(segment, HttpStatus.OK);
        } else {
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 添加新的单行 Inland River Segment
     *
     * @param segment 新的 InlandRiverSegment 对象
     * @return 创建成功的对象
     */
    @Operation(summary = "添加新的单条内河航段", description = "创建一条新的内河航段记录。")
    @PostMapping("/single")
    public ResponseEntity<InlandRiverSegment> createSingleInlandRiverSegment(
            @Validated @RequestBody InlandRiverSegment segment) {
        boolean saved = inlandRiverSegmentService.save(segment);
        if (saved) {
            return new ResponseEntity<>(segment, HttpStatus.CREATED);
        } else {
            return new ResponseEntity<>(HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 批量添加 Inland River Segments
     *
     * @param segments 要添加的 InlandRiverSegment 对象列表
     * @return 添加成功的数量
     */
    @Operation(summary = "批量添加内河航段", description = "一次性创建多条内河航段记录。")
    @PostMapping("/batch")
    public ResponseEntity<String> createBatchInlandRiverSegments(
            @Validated @RequestBody List<InlandRiverSegment> segments) {
        if (segments == null || segments.isEmpty()) {
            return new ResponseEntity<>("请求体为空或无数据", HttpStatus.BAD_REQUEST);
        }
        boolean saved = inlandRiverSegmentService.saveBatchSegments(segments);
        if (saved) {
            return new ResponseEntity<>("批量添加成功", HttpStatus.CREATED);
        } else {
            return new ResponseEntity<>("批量添加失败", HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 根据 ID 更新 Inland River Segment
     *
     * @param id      InlandRiverSegment 的 ID
     * @param segment 更新后的 InlandRiverSegment 对象
     * @return 更新后的 InlandRiverSegment 对象
     */
    @Operation(summary = "根据 ID 更新内河航段", description = "根据提供的 ID 更新特定的内河航段记录。")
    @PutMapping("/{id}")
    public ResponseEntity<InlandRiverSegment> updateInlandRiverSegment(
            @PathVariable Integer id,
            @Validated @RequestBody InlandRiverSegment segment) {
        segment.setId(id); // 确保 ID 一致
        boolean updated = inlandRiverSegmentService.updateById(segment);
        if (updated) {
            InlandRiverSegment updatedSegment = inlandRiverSegmentService.getById(id);
            return new ResponseEntity<>(updatedSegment, HttpStatus.OK);
        } else {
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 根据 ID 删除 Inland River Segment
     *
     * @param id InlandRiverSegment 的 ID
     * @return 无内容
     */
    @Operation(summary = "根据 ID 删除内河航段", description = "根据提供的 ID 删除特定的内河航段记录。")
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteInlandRiverSegment(@PathVariable Long id) {
        boolean removed = inlandRiverSegmentService.removeById(id);
        if (removed) {
            return new ResponseEntity<>(HttpStatus.NO_CONTENT);
        } else {
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    /**
     * 查询表格所有信息（不分页）
     *
     * @return 所有 Inland River Segments 列表
     */
    @Operation(summary = "查询所有内河航段（不分页）", description = "获取所有内河航段的完整列表，不进行分页。")
    @GetMapping("/all")
    public ResponseEntity<List<InlandRiverSegment>> getAllInlandRiverSegmentsNoPagination() {
        List<InlandRiverSegment> segments = inlandRiverSegmentService.list();
        return new ResponseEntity<>(segments, HttpStatus.OK);
    }
}
