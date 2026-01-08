/*
package com.wslab.applicabilityevaluation.controller;
import com.wslab.applicabilityevaluation.model.po.Shaft;
import com.wslab.applicabilityevaluation.service.ShaftService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import io.swagger.v3.oas.annotations.Operation;
import java.util.List;

@RestController
@RequestMapping("/api/shaft")
public class ShaftController {

    @Autowired
    private ShaftService shaftService;

    // 查询所有轴系
    @Operation(summary = "查询所有轴系", description = "获取所有轴系的记录")
    @GetMapping
    public List<Shaft> getAllShafts() {
        // 返回所有轴系记录
        return shaftService.getAllShafts();
    }
    // 根据ID查询轴系
    @Operation(summary = "根据ID查询轴系", description = "根据指定ID获取对应的轴系记录")
    @GetMapping("/{id}")
    public Shaft getShaftById(@PathVariable Long id) {
        // 返回指定ID的轴系记录
        return shaftService.getShaftById(id);
    }
    // 添加新的轴系
    @Operation(summary = "添加新的轴系", description = "向系统中添加新的轴系记录")
    @PostMapping
    public String addShaft(@RequestBody Shaft shaft) {
        // 添加新轴系
        shaftService.addShaft(shaft);
        return "Shaft added successfully";
    }
    // 更新轴系
    @Operation(summary = "更新轴系", description = "根据ID更新指定的轴系记录")
    @PutMapping("/{id}")
    public String updateShaft(@PathVariable Long id, @RequestBody Shaft shaft) {
        // 设置ID以进行更新操作
        shaft.setId(id);
        shaftService.updateShaft(shaft);
        return "Shaft updated successfully";
    }
    // 删除轴系
    @Operation(summary = "删除轴系", description = "根据指定ID删除对应的轴系记录")
    @DeleteMapping("/{id}")
    public String deleteShaft(@PathVariable Long id) {
        // 删除指定ID的轴系记录
        shaftService.deleteShaft(id);
        return "Shaft deleted successfully";
    }
    // 批量添加轴系
    @Operation(summary = "批量添加轴系", description = "向系统中批量添加多个轴系记录")
    @PostMapping("/batch")
    public String batchAddShafts(@RequestBody List<Shaft> shafts) {
        // 批量添加轴系
        shaftService.batchInsert(shafts);
        return "Shafts added successfully";
    }
}
*/
