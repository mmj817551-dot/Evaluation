/*
package com.wslab.applicabilityevaluation.controller;
import com.wslab.applicabilityevaluation.model.po.Gearbox;
import com.wslab.applicabilityevaluation.service.GearboxService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import io.swagger.v3.oas.annotations.Operation;
import java.util.List;

@RestController
@RequestMapping("/api/gearbox")
public class GearboxController {

    @Autowired
    private GearboxService gearboxService;
    // 查询所有齿轮箱
    @Operation(summary = "查询所有齿轮箱", description = "获取所有齿轮箱的记录")
    @GetMapping
    public List<Gearbox> getAllGearboxes() {
        // 返回所有齿轮箱记录
        return gearboxService.getAllGearboxes();
    }
    // 根据ID查询齿轮箱
    @Operation(summary = "根据ID查询齿轮箱", description = "根据指定ID获取对应的齿轮箱记录")
    @GetMapping("/{id}")
    public Gearbox getGearboxById(@PathVariable Long id) {
        // 返回指定ID的齿轮箱记录
        return gearboxService.getGearboxById(id);
    }
    // 添加新的齿轮箱
    @Operation(summary = "添加新的齿轮箱", description = "向系统中添加新的齿轮箱记录")
    @PostMapping
    public String addGearbox(@RequestBody Gearbox gearbox) {
        // 添加新齿轮箱
        gearboxService.addGearbox(gearbox);
        return "Gearbox added successfully";
    }
    // 更新齿轮箱
    @Operation(summary = "更新齿轮箱", description = "根据ID更新指定的齿轮箱记录")
    @PutMapping("/{id}")
    public String updateGearbox(@PathVariable Long id, @RequestBody Gearbox gearbox) {
        // 设置ID以进行更新操作
        gearbox.setId(id);
        gearboxService.updateGearbox(gearbox);
        return "Gearbox updated successfully";
    }
    // 删除齿轮箱
    @Operation(summary = "删除齿轮箱", description = "根据指定ID删除对应的齿轮箱记录")
    @DeleteMapping("/{id}")
    public String deleteGearbox(@PathVariable Long id) {
        // 删除指定ID的齿轮箱记录
        gearboxService.deleteGearbox(id);
        return "Gearbox deleted successfully";
    }
    // 批量添加齿轮箱
    @Operation(summary = "批量添加齿轮箱", description = "向系统中批量添加多个齿轮箱记录")
    @PostMapping("/batch")
    public String batchAddGearboxes(@RequestBody List<Gearbox> gearboxes) {
        // 批量添加齿轮箱
        gearboxService.batchInsert(gearboxes);
        return "Gearboxes added successfully";
    }
}
*/
