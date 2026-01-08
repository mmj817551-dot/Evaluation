package com.wslab.applicabilityevaluation.util;
import com.wslab.applicabilityevaluation.mapper.*;
import com.wslab.applicabilityevaluation.model.po.*;
import com.wslab.applicabilityevaluation.model.dto.Individual;
import java.util.List;
import java.util.Random;
import java.util.stream.Collectors;

public class Mutation {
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
    public static void initializeId(PowerUnitMapper powerUnitMapper) {
        // 加载所有组件的 ID 列表
        engineIds = powerUnitMapper.getAllIds();
    }
    public static void polynomialMutation(Individual individual, double mutationRate)  {
        // 确保 ID 列表已经被初始化
        if (engineIds == null || gearboxIds == null || grankShaftIds == null ||
                intermediateShaftIds == null || sternShaftIds == null || propellerIds == null) {
            throw new IllegalStateException("ID lists are not initialized. Please call initializeIds() first.");
        }
        Random rand = new Random();
        // 对每个组件进行变异
        // engineId
        if (rand.nextDouble() < mutationRate) {
            String engineBinary = individual.getEngineIdBinary();
            int mutatePoint = rand.nextInt(engineBinary.length());
            engineBinary = flipBit(engineBinary, mutatePoint);
            individual.setEngineIdFromBinary(padBinaryString(engineBinary, 10));
        }

        // gearboxId
        if (rand.nextDouble() < mutationRate) {
            String gearboxBinary = individual.getGearboxIdBinary();
            int mutatePoint = rand.nextInt(gearboxBinary.length());
            gearboxBinary = flipBit(gearboxBinary, mutatePoint);
            individual.setGearboxIdFromBinary(padBinaryString(gearboxBinary, 10));
        }

        // grankShaftId
        if (rand.nextDouble() < mutationRate) {
            String grankShaftBinary = individual.getGrankShaftIdBinary();
            int mutatePoint = rand.nextInt(grankShaftBinary.length());
            grankShaftBinary = flipBit(grankShaftBinary, mutatePoint);
            individual.setGrankShaftIdFromBinary(padBinaryString(grankShaftBinary, 10));
        }

        // intermediateShaftId
        if (rand.nextDouble() < mutationRate) {
            String intermediateShaftBinary = individual.getIntermediateIdBinary();
            int mutatePoint = rand.nextInt(intermediateShaftBinary.length());
            intermediateShaftBinary = flipBit(intermediateShaftBinary, mutatePoint);
            individual.setIntermediateIdFromBinary(padBinaryString(intermediateShaftBinary, 10));
        }

        // sternShaftId
        if (rand.nextDouble() < mutationRate) {
            String sternShaftBinary = individual.getSternShaftIdBinary();
            int mutatePoint = rand.nextInt(sternShaftBinary.length());
            sternShaftBinary = flipBit(sternShaftBinary, mutatePoint);
            individual.setSternShaftIdFromBinary(padBinaryString(sternShaftBinary, 10));
        }

        // propellerId
        if (rand.nextDouble() < mutationRate) {
            String propellerBinary = individual.getPropellerIdBinary();
            int mutatePoint = rand.nextInt(propellerBinary.length());
            propellerBinary = flipBit(propellerBinary, mutatePoint);
            individual.setPropellerIdFromBinary(padBinaryString(propellerBinary, 10));
        }

        // 修正边界
        correctOverflow(individual);
    }

    /**
     * 多项式变异，仅针对 engineId（只考虑一个组件）。
     *
     * @param individual   个体
     * @param mutationRate 变异概率
     */
    public static void polynomialMutationForEngineOnly(Individual individual, double mutationRate) {
        // 确保 engineIds 已经被初始化
        if (engineIds == null) {
            throw new IllegalStateException("Engine ID list is not initialized. Please call initializeId() first.");
        }
        Random rand = new Random();

        // 对 engineId 进行变异
        if (rand.nextDouble() < mutationRate) {
            String engineBinary = individual.getEngineIdBinary();
            int mutatePoint = rand.nextInt(engineBinary.length());
            engineBinary = flipBit(engineBinary, mutatePoint);
            individual.setEngineIdFromBinary(padBinaryString(engineBinary, 10));
        }

        // 修正边界
        correctEngineOverflow(individual);
    }


    /**
     * 翻转二进制字符串中的某个位
     * @param binary 原始二进制字符串
     * @param position 翻转的位置
     * @return 变异后的二进制字符串
     */
    private static String flipBit(String binary, int position) {
        char[] chars = binary.toCharArray();
        chars[position] = (chars[position] == '0') ? '1' : '0';
        return new String(chars);
    }
    /**
     * 保证二进制字符串长度一致，填充或截取为指定长度
     * @param binary 原始二进制字符串
     * @param length 期望的长度
     * @return 填充或截取后的二进制字符串
     */
    private static String padBinaryString(String binary, int length) {
        if (binary.length() < length) {
            return String.format("%" + length + "s", binary).replace(' ', '0');
        } else if (binary.length() > length) {
            return binary.substring(binary.length() - length); // 截取到目标长度
        } else {
            return binary;
        }
    }
    /**
     * 修正个体的基因溢出，确保基因在有效范围内
     */
    private static void correctOverflow(Individual individual) {
        // 确保 engineId 在合法范围内
        if (individual.getEngineId() < 1) {
            individual.setEngineId(engineIds.get(0));
        } else if (individual.getEngineId() > engineIds.size()) {
            individual.setEngineId(engineIds.get(engineIds.size() - 1));
        }
        // 确保 gearboxId 在合法范围内
        if (individual.getGearboxId() < 1) {
            individual.setGearboxId(gearboxIds.get(0));
        } else if (individual.getGearboxId() > gearboxIds.size()) {
            individual.setGearboxId(gearboxIds.get(gearboxIds.size() - 1));
        }
        // 确保 grankShaftId 在合法范围内
        if (individual.getGrankShaftId() < 1) {
            individual.setGrankShaftId(grankShaftIds.get(0));
        } else if (individual.getGrankShaftId() > grankShaftIds.size()) {
            individual.setGrankShaftId(grankShaftIds.get(grankShaftIds.size() - 1));
        }
        // 确保 intermediateShaftId 在合法范围内
        if (individual.getIntermediateShaftId() < 1) {
            individual.setIntermediateShaftId(intermediateShaftIds.get(0));
        } else if (individual.getIntermediateShaftId() > intermediateShaftIds.size()) {
            individual.setIntermediateShaftId(intermediateShaftIds.get(intermediateShaftIds.size() - 1));
        }
        // 确保 sternShaftId 在合法范围内
        if (individual.getSternShaftId() < 1) {
            individual.setSternShaftId(sternShaftIds.get(0));
        } else if (individual.getSternShaftId() > sternShaftIds.size()) {
            individual.setSternShaftId(sternShaftIds.get(sternShaftIds.size() - 1));
        }
        // 确保 propellerId 在合法范围内
        if (individual.getPropellerId() < 1) {
            individual.setPropellerId(propellerIds.get(0));
        } else if (individual.getPropellerId() > propellerIds.size()) {
            individual.setPropellerId(propellerIds.get(propellerIds.size() - 1));
        }
    }
    /**
     * 修正 engineId 的溢出，确保 engineId 在 [1, engineIds.size()] 范围内
     */
    private static void correctEngineOverflow(Individual individual) {
        if (individual.getEngineId() < 1) {
            individual.setEngineId(engineIds.get(0));
        } else if (individual.getEngineId() > engineIds.size()) {
            individual.setEngineId(engineIds.get(engineIds.size() - 1));
        }
    }
}