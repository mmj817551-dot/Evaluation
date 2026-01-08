package com.wslab.applicabilityevaluation.util;
import com.wslab.applicabilityevaluation.mapper.*;
import com.wslab.applicabilityevaluation.model.dto.Individual;
import com.wslab.applicabilityevaluation.model.po.*;

import java.util.List;
import java.util.Random;
import java.util.stream.Collectors;

public class Crossover {

    private static List<Integer> engineIds;
    private static List<Integer> gearboxIds;
    private static List<Integer> grankShaftIds;
    private static List<Integer> intermediateShaftIds;
    private static List<Integer> sternShaftIds;
    private static List<Integer> propellerIds;
    /**
     * 初始化 ID 列表，避免每次调用时重复加载
     */
    public static void initializeIds(PowerUnitMapper powerUnitMapper, GearboxNewMapper gearboxNewMapper,
                                     PropellerNewMapper propellerNewMapper, GrankShaftMapper grankShaftMapper,
                                     IntermediateShaftMapper intermediateShaftMapper, SternShaftMapper sternShaftMapper) {
        // 加载所有组件的 ID 列表
        engineIds = powerUnitMapper.getAllIds();
        gearboxIds = gearboxNewMapper.selectList(null).stream()
                .map(GearboxNew::getId)
                .collect(Collectors.toList());
        grankShaftIds = grankShaftMapper.selectList(null).stream()
                .map(GrankShaft::getId)
                .collect(Collectors.toList());
        intermediateShaftIds = intermediateShaftMapper.selectList(null).stream()
                .map(IntermediateShaft::getId)
                .collect(Collectors.toList());
        sternShaftIds = sternShaftMapper.selectList(null).stream()
                .map(SternShaft::getId)
                .collect(Collectors.toList());
        propellerIds = propellerNewMapper.selectList(null).stream()
                .map(PropellerNew::getId)
                .collect(Collectors.toList());
    }
    /**
     * 初始化 ID 列表，避免每次调用时重复加载
     */
    public static void initializeId(PowerUnitMapper powerUnitMapper) {
        // 加载所有组件的 ID 列表
        engineIds = powerUnitMapper.getAllIds();
    }
    /**
     * 模拟二进制交叉（针对四个组件：engineId、gearboxId、shaftId、propellerId）
     */
    public static Individual[] sbxCrossover(Individual parent1, Individual parent2, double crossoverRate)
    {
        // 确保 ID 列表已经被初始化
        if (engineIds == null || gearboxIds == null || grankShaftIds == null ||
                intermediateShaftIds == null || sternShaftIds == null || propellerIds == null) {
            throw new IllegalStateException("ID lists are not initialized. Please call initializeIds() first.");
        }
        Random rand = new Random();

        // 交叉发生时
        if (rand.nextDouble() < crossoverRate) {
            // 针对每个基因（engineId, gearboxId, grankShaftId, intermediateShaftId, sternShaftId, propellerId）执行交叉
            String engineBinary1 = padBinaryString(parent1.getEngineIdBinary(), 10);
            String engineBinary2 = padBinaryString(parent2.getEngineIdBinary(), 10);
            String gearboxBinary1 = padBinaryString(parent1.getGearboxIdBinary(), 10);
            String gearboxBinary2 = padBinaryString(parent2.getGearboxIdBinary(), 10);
            String grankShaftBinary1 = padBinaryString(parent1.getGrankShaftIdBinary(), 10);
            String grankShaftBinary2 = padBinaryString(parent2.getGrankShaftIdBinary(), 10);
            String intermediateShaftBinary1 = padBinaryString(parent1.getIntermediateIdBinary(), 10);
            String intermediateShaftBinary2 = padBinaryString(parent2.getIntermediateIdBinary(), 10);
            String sternShaftBinary1 = padBinaryString(parent1.getSternShaftIdBinary(), 10);
            String sternShaftBinary2 = padBinaryString(parent2.getSternShaftIdBinary(), 10);
            String propellerBinary1 = padBinaryString(parent1.getPropellerIdBinary(), 10);
            String propellerBinary2 = padBinaryString(parent2.getPropellerIdBinary(), 10);

            int crossoverPoint = Math.min(engineBinary1.length(), engineBinary2.length()) / 2;

            // engineId 的单点交叉
            String newEngineBinary1 = engineBinary1.substring(0, crossoverPoint) + engineBinary2.substring(crossoverPoint);
            String newEngineBinary2 = engineBinary2.substring(0, crossoverPoint) + engineBinary1.substring(crossoverPoint);

            // gearboxId 的单点交叉
            String newGearboxBinary1 = gearboxBinary1.substring(0, crossoverPoint) + gearboxBinary2.substring(crossoverPoint);
            String newGearboxBinary2 = gearboxBinary2.substring(0, crossoverPoint) + gearboxBinary1.substring(crossoverPoint);

            // shaftId 的单点交叉
            //String newShaftBinary1 = shaftBinary1.substring(0, crossoverPoint) + shaftBinary2.substring(crossoverPoint);
            //String newShaftBinary2 = shaftBinary2.substring(0, crossoverPoint) + shaftBinary1.substring(crossoverPoint);

            String newGrankShaftBinary1 = grankShaftBinary1.substring(0, crossoverPoint) + grankShaftBinary2.substring(crossoverPoint);
            String newGrankShaftBinary2 = grankShaftBinary2.substring(0, crossoverPoint) + grankShaftBinary1.substring(crossoverPoint);

            String newIntermediateShaftBinary1 = intermediateShaftBinary1.substring(0, crossoverPoint) + intermediateShaftBinary2.substring(crossoverPoint);
            String newIntermediateShaftBinary2 = intermediateShaftBinary2.substring(0, crossoverPoint) + intermediateShaftBinary1.substring(crossoverPoint);

            String newSternShaftBinary1 = sternShaftBinary1.substring(0, crossoverPoint) + sternShaftBinary2.substring(crossoverPoint);
            String newSternShaftBinary2 = sternShaftBinary2.substring(0, crossoverPoint) + sternShaftBinary1.substring(crossoverPoint);

            // propellerId 的单点交叉
            String newPropellerBinary1 = propellerBinary1.substring(0, crossoverPoint) + propellerBinary2.substring(crossoverPoint);
            String newPropellerBinary2 = propellerBinary2.substring(0, crossoverPoint) + propellerBinary1.substring(crossoverPoint);

            // 创建子代个体
            //Individual child1 = new Individual(parent1.getEngineId(), parent1.getGearboxId(), parent1.getShaftId(), parent1.getPropellerId());
            Individual child1 = new Individual(parent1.getEngineId(), parent1.getGearboxId(), parent1.getGrankShaftId(),
                    parent1.getIntermediateShaftId(), parent1.getSternShaftId(), parent1.getPropellerId());
            //child1.setShaftIdFromBinary(newShaftBinary1);
            child1.setEngineIdFromBinary(newEngineBinary1);
            child1.setGearboxIdFromBinary(newGearboxBinary1);
            child1.setGrankShaftIdFromBinary(newGrankShaftBinary1);
            child1.setIntermediateIdFromBinary(newIntermediateShaftBinary1);
            child1.setSternShaftIdFromBinary(newSternShaftBinary1);
            child1.setPropellerIdFromBinary(newPropellerBinary1);

            Individual child2 = new Individual(parent2.getEngineId(), parent2.getGearboxId(), parent2.getGrankShaftId(),
                    parent2.getIntermediateShaftId(), parent2.getSternShaftId(), parent2.getPropellerId());
            child2.setEngineIdFromBinary(newEngineBinary2);
            child2.setGearboxIdFromBinary(newGearboxBinary2);
            child2.setGrankShaftIdFromBinary(newGrankShaftBinary2);
            child2.setIntermediateIdFromBinary(newIntermediateShaftBinary2);
            child2.setSternShaftIdFromBinary(newSternShaftBinary2);
            child2.setPropellerIdFromBinary(newPropellerBinary2);

            // 修正溢出问题，确保基因值在 [1, size()] 范围内
            correctOverflow(child1);
            correctOverflow(child2);
            return new Individual[]{child1, child2};
        } else {
            // 没有发生交叉，直接返回父代
            return new Individual[]{parent1, parent2};
        }
    }

    /**
     * 修正个体的基因溢出，确保基因在 [1, size() ] 范围内
     */
    private static void correctOverflow(Individual individual) {
        if (individual.getEngineId() < 1) {
            individual.setEngineId(1);
        } else if (individual.getEngineId() >= engineIds.size()) {
            individual.setEngineId(engineIds.size());
        }

        if (individual.getGearboxId() < 1) {
            individual.setGearboxId(1);
        } else if (individual.getGearboxId() >= gearboxIds.size()) {
            individual.setGearboxId(gearboxIds.size());
        }
        //if (individual.getShaftId() < 1) {
        //    individual.setShaftId(1);
        //} else if (individual.getShaftId() >= shaftIds.size()) {
        //    individual.setShaftId(shaftIds.size());
        //}
        if (individual.getGrankShaftId() < 1 || individual.getGrankShaftId() > grankShaftIds.size()) {
            individual.setGrankShaftId(grankShaftIds.get(Math.max(0, Math.min(grankShaftIds.size() - 1, individual.getGrankShaftId() - 1))));
        }

        if (individual.getIntermediateShaftId() < 1 || individual.getIntermediateShaftId() > intermediateShaftIds.size()) {
            individual.setIntermediateShaftId(intermediateShaftIds.get(Math.max(0, Math.min(intermediateShaftIds.size() - 1, individual.getIntermediateShaftId() - 1))));
        }

        if (individual.getSternShaftId() < 1 || individual.getSternShaftId() > sternShaftIds.size()) {
            individual.setSternShaftId(sternShaftIds.get(Math.max(0, Math.min(sternShaftIds.size() - 1, individual.getSternShaftId() - 1))));
        }
        if (individual.getPropellerId() < 1) {
            individual.setPropellerId(1);
        } else if (individual.getPropellerId() >= propellerIds.size()) {
            individual.setPropellerId(propellerIds.size());
        }
    }

    /**
     * 模拟二进制交叉，仅针对 engineId（只考虑一个组件）。
     *
     * @param parent1      父代个体1
     * @param parent2      父代个体2
     * @param crossoverRate 交叉概率
     * @return 交叉后的子代个体数组
     */
    public static Individual[] sbxCrossoverWithEngineOnly(Individual parent1, Individual parent2, double crossoverRate) {
        // 确保 engineIds 已经被初始化
        if (engineIds == null) {
            throw new IllegalStateException("Engine ID list is not initialized. Please call initializeId() first.");
        }
        Random rand = new Random();

        // 交叉发生时
        if (rand.nextDouble() < crossoverRate) {
            // 针对 engineId 执行交叉
            String engineBinary1 = padBinaryString(parent1.getEngineIdBinary(), 10);
            String engineBinary2 = padBinaryString(parent2.getEngineIdBinary(), 10);

            int crossoverPoint = Math.min(engineBinary1.length(), engineBinary2.length()) / 2;

            // engineId 的单点交叉
            String newEngineBinary1 = engineBinary1.substring(0, crossoverPoint) + engineBinary2.substring(crossoverPoint);
            String newEngineBinary2 = engineBinary2.substring(0, crossoverPoint) + engineBinary1.substring(crossoverPoint);

            // 创建子代个体（仅设置 engineId）
            Individual child1 = new Individual(parent1.getEngineId()); // 使用只包含 engineId 的构造函数
            child1.setEngineIdFromBinary(newEngineBinary1);

            Individual child2 = new Individual(parent2.getEngineId()); // 使用只包含 engineId 的构造函数
            child2.setEngineIdFromBinary(newEngineBinary2);

            // 修正溢出问题，确保 engineId 在 [1, engineIds.size()] 范围内
            correctEngineOverflow(child1);
            correctEngineOverflow(child2);

            return new Individual[]{child1, child2};
        } else {
            // 没有发生交叉，直接返回父代
            return new Individual[]{parent1, parent2};
        }
    }

    /**
     * 修正 engineId 的溢出，确保 engineId 在 [1, engineIds.size()] 范围内
     */
    private static void correctEngineOverflow(Individual individual) {
        if (individual.getEngineId() < 1) {
            individual.setEngineId(1);
        } else if (individual.getEngineId() > engineIds.size()) {
            individual.setEngineId(engineIds.size());
        }
    }

    private static String padBinaryString(String binary, int length) {
        while (binary.length() < length) {
            binary = "0" + binary;
        }
        return binary;
    }
}
