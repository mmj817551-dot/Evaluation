package com.wslab.applicabilityevaluation.util;
import com.wslab.applicabilityevaluation.model.dto.Individual;
import java.util.ArrayList;
import java.util.List;

public class NSGA2Utils {
    private static final double ECONOMIC_THRESHOLD = 1e3;  // 经济性阈值
    private static final double EMISSION_THRESHOLD = 1e-4;  // 排放性阈值
    /**
     * 非支配排序的实现，返回帕累托前沿的列表。
     */
    public static List<List<Individual>> nonDominatedSorting(List<Individual> population) {
        List<List<Individual>> paretoFronts = new ArrayList<>();
        List<Individual> firstFront = new ArrayList<>();
        // 初始化每个个体的支配计数器和被支配列表，避免多余的对象创建
        for (Individual p : population) {
            p.dominatedCount = 0;
            p.dominates = new ArrayList<>(population.size() / 2); // 避免频繁扩展
        }
        // 非支配排序
        for (int i = 0; i < population.size(); i++) {
            Individual p = population.get(i);
            for (int j = 0; j < population.size(); j++) {
                if (i != j) {
                    Individual q = population.get(j);
                    if (dominates(p, q)) {
                        p.dominates.add(q);
                    } else if (dominates(q, p)) {
                        p.dominatedCount++;
                    }
                }
            }
            if (p.dominatedCount == 0) {
                p.rank = 1; // 第一层帕累托前沿
                // 确保前沿中没有重复个体
                if (!firstFront.contains(p)) {
                    firstFront.add(p);
                }
            }
        }

        paretoFronts.add(firstFront);
        List<Individual> currentFront = firstFront;
        // 构建其他帕累托前沿，避免无限循环
        while (!currentFront.isEmpty()) {
            List<Individual> nextFront = new ArrayList<>();
            for (Individual p : currentFront) {
                for (Individual q : p.dominates) {
                    q.dominatedCount--;
                    if (q.dominatedCount == 0) {
                        q.rank = paretoFronts.size() + 1;
                        nextFront.add(q);
                    }
                }
            }
            // 终止条件：如果 nextFront 为空，则停止处理
            if (nextFront.isEmpty()) {
                break;
            }
            paretoFronts.add(nextFront);
            currentFront = nextFront;
            // 主动释放内存，防止内存溢出
            System.gc();
        }
        return paretoFronts;
    }

    /**
     * 检查个体 p 是否支配个体 q。
     * 所有指标均为最大化：经济性、安全性、燃料可供性、技术成熟度、排放性（已反转为最大化）。
     */
    private static boolean dominates(Individual p, Individual q) {
        double[] pFitness = p.getFitness();
        double[] qFitness = q.getFitness();
        boolean betterInOneObjective = false; // 至少有一个目标更优
        boolean worseInOneObjective = false;  // 任何一个目标都不差

        // 经济性 (最大化)
        if ((Math.abs(pFitness[0] - qFitness[0]) > ECONOMIC_THRESHOLD) && pFitness[0] < qFitness[0]) {
            worseInOneObjective = true; // p 在经济性上表现更差
        } else if (Math.abs(pFitness[0] - qFitness[0]) > ECONOMIC_THRESHOLD && pFitness[0] > qFitness[0]) {
            betterInOneObjective = true; // p 在经济性上表现更好
        }
        // 排放性 (最大化) - 现在已反转为“越大越好”，所以直接比较大小即可
        if (Math.abs(pFitness[1] - qFitness[1]) > EMISSION_THRESHOLD && pFitness[1] < qFitness[1]) {
            worseInOneObjective = true; // p 在排放性上表现更差
        } else if (Math.abs(pFitness[1] - qFitness[1]) > EMISSION_THRESHOLD && pFitness[1] > qFitness[1]) {
            betterInOneObjective = true; // p 在排放性上表现更好
        }
        // 安全性 (最大化)
        if (pFitness[2] < qFitness[2]) {
            worseInOneObjective = true;
        } else if (pFitness[2] > qFitness[2]) {
            betterInOneObjective = true;
        }
        // 燃料可供性 (最大化)
        if (pFitness[3] < qFitness[3]) {
            worseInOneObjective = true;
        } else if (pFitness[3] > qFitness[3]) {
            betterInOneObjective = true;
        }
        // 技术成熟度 (最大化)
        if (pFitness[4] < qFitness[4]) {
            worseInOneObjective = true;
        } else if (pFitness[4] > qFitness[4]) {
            betterInOneObjective = true;
        }
        // 如果 p 至少在一个目标上表现更好，并且在其他目标上不差，则支配 q
        return betterInOneObjective && !worseInOneObjective;
    }

    /**
     * 计算个体的拥挤距离。
     */
    public static double[] calculateCrowdingDistance(List<Individual> front) {
        int n = front.size();
        double[] crowdingDistance = new double[n];

        if (n == 0) {
            return crowdingDistance;
        }

        int numObjectives = front.get(0).getFitness().length;
        // 初始化距离为 0
        for (int i = 0; i < n; i++) {
            crowdingDistance[i] = 0.0;
        }
        // 对每个目标单独计算拥挤距离
        for (int m = 0; m < numObjectives; m++) {
            int finalM = m;
            // 从大到小排序，因为所有指标越大越好
            front.sort((o1, o2) -> Double.compare(o2.getFitness()[finalM], o1.getFitness()[finalM]));

            // 极端点的拥挤距离设为一个较大的常数（不是无穷大）
            crowdingDistance[0] = 1e6;
            crowdingDistance[n - 1] = 1e6;

            // 计算剩余个体的拥挤距离
            double minObjectiveValue = front.get(n - 1).getFitness()[m];  // 注意：排序后的最小值
            double maxObjectiveValue = front.get(0).getFitness()[m];      // 注意：排序后的最大值

            if (maxObjectiveValue > minObjectiveValue) {
                for (int i = 1; i < n - 1; i++) {
                    crowdingDistance[i] += (front.get(i + 1).getFitness()[m] - front.get(i - 1).getFitness()[m])
                            / (maxObjectiveValue - minObjectiveValue);
                }
            }
        }
        return crowdingDistance;
    }
}
