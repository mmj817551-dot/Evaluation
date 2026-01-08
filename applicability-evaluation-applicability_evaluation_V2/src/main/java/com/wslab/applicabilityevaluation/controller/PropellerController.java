/*
package com.wslab.applicabilityevaluation.controller;
import com.wslab.applicabilityevaluation.model.po.Propeller;
import com.wslab.applicabilityevaluation.service.PropellerService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import io.swagger.v3.oas.annotations.Operation;
import java.util.List;

@RestController
@RequestMapping("/api/propeller")
public class PropellerController {

    @Autowired
    private PropellerService propellerService;

    // 查询所有螺旋桨
    @Operation(summary = "查询所有螺旋桨", description = "获取所有螺旋桨的记录")
    @GetMapping
    public List<Propeller> getAllPropellers() {
        return propellerService.getAllPropellers();
    }
    // 根据ID查询螺旋桨
    @Operation(summary = "根据ID查询螺旋桨", description = "根据指定ID获取对应的螺旋桨记录")
    @GetMapping("/{id}")
    public Propeller getPropellerById(@PathVariable Long id) {
        return propellerService.getPropellerById(id);
    }
    // 添加新的螺旋桨
    @Operation(summary = "添加新的螺旋桨", description = "向系统中添加新的螺旋桨记录")
    @PostMapping
    public String addPropeller(@RequestBody Propeller propeller) {
        propellerService.addPropeller(propeller);
        return "Propeller added successfully";
    }
    // 更新螺旋桨
    @Operation(summary = "更新螺旋桨", description = "根据ID更新指定的螺旋桨记录")
    @PutMapping("/{id}")
    public String updatePropeller(@PathVariable Long id, @RequestBody Propeller propeller) {
        propeller.setId(id);
        propellerService.updatePropeller(propeller);
        return "Propeller updated successfully";
    }
    // 删除螺旋桨
    @Operation(summary = "删除螺旋桨", description = "根据指定ID删除对应的螺旋桨记录")
    @DeleteMapping("/{id}")
    public String deletePropeller(@PathVariable Long id) {
        propellerService.deletePropeller(id);
        return "Propeller deleted successfully";
    }
    // 批量添加螺旋桨
    @Operation(summary = "批量添加螺旋桨", description = "向系统中批量添加多个螺旋桨记录")
    @PostMapping("/batch")
    public String batchAddPropellers(@RequestBody List<Propeller> propellers) {
        propellerService.batchInsert(propellers);
        return "Propellers added successfully";
    }
}
*/
