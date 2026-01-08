package com.wslab.applicabilityevaluation.controller;
import com.wslab.applicabilityevaluation.model.po.Powerunit;
import com.wslab.applicabilityevaluation.service.PowerUnitService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import io.swagger.v3.oas.annotations.Operation;
import java.util.List;

@RestController
@RequestMapping("/api/powerunit")
public class PowerUnitController {

    @Autowired
    private PowerUnitService powerUnitService;

    // 查询所有动力单元
    @Operation(summary = "查询所有动力单元", description = "获取所有动力单元的记录")
    @GetMapping
    public List<Powerunit> getAllPowerUnits() {
        return powerUnitService.getAllPowerUnits();
    }
    // 根据ID查询动力单元
    @Operation(summary = "根据ID查询动力单元", description = "根据指定ID获取对应的动力单元记录")
    @GetMapping("/{id}")
    public Powerunit getPowerUnitById(@PathVariable Long id) {
        return powerUnitService.getPowerUnitById(id);
    }
    // 添加新动力单元
    @Operation(summary = "添加新动力单元", description = "向系统中添加新的动力单元记录")
    @PostMapping
    public String addPowerUnit(@RequestBody Powerunit powerUnit) {
        powerUnitService.addPowerUnit(powerUnit);
        return "Powerunit added successfully";
    }
    // 批量添加动力单元
    @Operation(summary = "批量添加动力单元", description = "向系统中批量添加多个动力单元记录")
    @PostMapping("/batch")
    public String batchAddPowerUnits(@RequestBody List<Powerunit> powerUnits) {
        powerUnitService.batchInsert(powerUnits);
        return "Powerunits added successfully";
    }
    // 更新动力单元
    @Operation(summary = "更新动力单元", description = "根据ID更新指定的动力单元记录")
    @PutMapping("/{id}")
    public String updatePowerUnit(@PathVariable Long id, @RequestBody Powerunit powerUnit) {
        powerUnit.setId(id); // 设置ID以进行更新操作
        powerUnitService.updatePowerUnit(powerUnit);
        return "Powerunit updated successfully";
    }
    // 删除动力单元
    @Operation(summary = "删除动力单元", description = "根据指定ID删除对应的动力单元记录")
    @DeleteMapping("/{id}")
    public String deletePowerUnit(@PathVariable Long id) {
        powerUnitService.deletePowerUnit(id);
        return "Powerunit deleted successfully";
    }
}
