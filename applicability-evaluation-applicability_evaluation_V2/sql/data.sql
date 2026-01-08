create database applicability_evaluation_data;
USE applicability_evaluation_data;
create table evaluation_result
(
    id                        varchar(255) not null
        primary key,
    economic_value            double       not null,
    emission_value            double       not null,
    safety_value              double       not null,
    fuel_availability_value   double       not null,
    technology_maturity_value double       not null
);

create table fuel
(
    id         int auto_increment
        primary key,
    fuel_type  varchar(255)   null,
    fuel_price decimal(10, 2) null
);

create table gearbox
(
    id         int auto_increment
        primary key,
    齿轮箱型号 varchar(255)   null,
    齿轮箱价格 decimal(10, 2) null
);

create table nsga2_result
(
    id                        varchar(255) not null
        primary key,
    economic_value            double       not null,
    emission_value            double       not null,
    safety_value              double       not null,
    fuel_availability_value   double       not null,
    technology_maturity_value double       not null
);

create table parameters
(
    id       bigint auto_increment
        primary key,
    水域     varchar(255) not null,
    船型     varchar(255) not null,
    船型吨位 double       not null,
    载重吨位 double       not null
);

create table paretofront
(
    id                        varchar(255) not null
        primary key,
    economic_value            double       not null,
    emission_value            double       not null,
    safety_value              double       not null,
    fuel_availability_value   double       not null,
    technology_maturity_value double       not null
);

create table powerunit
(
    id           int auto_increment
        primary key,
    动力类别     varchar(255)   null,
    动力单元型号 varchar(255)   null,
    动力单元价格 decimal(10, 2) null,
    额定功率     decimal(10, 2) null,
    最低消耗     decimal(10, 2) null,
    折价率       decimal(5, 2)  null,
    燃料价格     decimal(10, 2) null,
    故障率       decimal(5, 5)  null,
    长           int            null,
    宽           int            null,
    高           int            null,
    质量         decimal(10, 2) null,
    大修期       int            null,
    大修价格     decimal(10, 2) null,
    小修价格     decimal(10, 2) null,
    成熟度       decimal(5, 2)  null,
    碳转换系数   decimal(10, 5) null,
    使用年限     int            null
);

create table propeller
(
    id             int auto_increment
        primary key,
    螺旋桨型号     varchar(255)   null,
    螺旋桨价格     decimal(10, 2) null,
    螺旋桨推进类型 varchar(255)   null
);

create table shaft
(
    id     int auto_increment
        primary key,
    轴型号 varchar(255)   null,
    轴价格 decimal(10, 2) null
);

INSERT INTO applicability_evaluation_data.fuel (id, fuel_type, fuel_price) VALUES (1, '柴油', 6000.00);
INSERT INTO applicability_evaluation_data.fuel (id, fuel_type, fuel_price) VALUES (2, 'lng', 5000.00);
INSERT INTO applicability_evaluation_data.fuel (id, fuel_type, fuel_price) VALUES (3, '甲醇', 4000.00);
INSERT INTO applicability_evaluation_data.fuel (id, fuel_type, fuel_price) VALUES (4, '氨', 4500.00);
INSERT INTO applicability_evaluation_data.fuel (id, fuel_type, fuel_price) VALUES (5, '', 8000.00);
INSERT INTO applicability_evaluation_data.fuel (id, fuel_type, fuel_price) VALUES (6, '电力柴油混动', 7500.00);
INSERT INTO applicability_evaluation_data.fuel (id, fuel_type, fuel_price) VALUES (7, '液化天然气柴油混动', 5500.00);
INSERT INTO applicability_evaluation_data.fuel (id, fuel_type, fuel_price) VALUES (8, '氢燃料电池电力混动', 8500.00);
INSERT INTO applicability_evaluation_data.fuel (id, fuel_type, fuel_price) VALUES (9, '磷酸铁锂电池', 9000.00);

INSERT INTO applicability_evaluation_data.gearbox (id, 齿轮箱型号, 齿轮箱价格) VALUES (1, '1', 8045.00);
INSERT INTO applicability_evaluation_data.gearbox (id, 齿轮箱型号, 齿轮箱价格) VALUES (2, '2', 7230.00);
INSERT INTO applicability_evaluation_data.gearbox (id, 齿轮箱型号, 齿轮箱价格) VALUES (3, '3', 9763.00);

INSERT INTO applicability_evaluation_data.powerunit (id, 动力类别, 动力单元型号, 动力单元价格, 额定功率, 最低消耗, 折价率, 燃料价格, 故障率, 长, 宽, 高, 质量, 大修期, 大修价格, 小修价格, 成熟度, 碳转换系数, 使用年限) VALUES (1, '甲醇', 'JC1', 400000.00, 1000.00, 180.00, 5.00, 1375.00, 0.00100, 1540, 934, 1180, 1260.00, 334000, 40000.00, 5000.00, 5.00, 1.37500, 22);
INSERT INTO applicability_evaluation_data.powerunit (id, 动力类别, 动力单元型号, 动力单元价格, 额定功率, 最低消耗, 折价率, 燃料价格, 故障率, 长, 宽, 高, 质量, 大修期, 大修价格, 小修价格, 成熟度, 碳转换系数, 使用年限) VALUES (2, '柴油', 'CY1', 450000.00, 1200.00, 200.00, 4.00, 3206.00, 0.00200, 1600, 950, 1200, 1300.00, 350000, 45000.00, 6000.00, 5.00, 3.20600, 17);
INSERT INTO applicability_evaluation_data.powerunit (id, 动力类别, 动力单元型号, 动力单元价格, 额定功率, 最低消耗, 折价率, 燃料价格, 故障率, 长, 宽, 高, 质量, 大修期, 大修价格, 小修价格, 成熟度, 碳转换系数, 使用年限) VALUES (3, 'lng', 'LNG1', 500000.00, 1300.00, 190.00, 4.50, 2750.00, 0.00150, 1650, 960, 1230, 1400.00, 334000, 42000.00, 5500.00, 5.00, 2.75000, 16);
INSERT INTO applicability_evaluation_data.powerunit (id, 动力类别, 动力单元型号, 动力单元价格, 额定功率, 最低消耗, 折价率, 燃料价格, 故障率, 长, 宽, 高, 质量, 大修期, 大修价格, 小修价格, 成熟度, 碳转换系数, 使用年限) VALUES (4, '氨', 'H1', 600000.00, 1400.00, 150.00, 5.00, 2500.00, 0.00100, 1550, 920, 1150, 1200.00, 310000, 40000.00, 5000.00, 5.00, 0.00000, 22);
INSERT INTO applicability_evaluation_data.powerunit (id, 动力类别, 动力单元型号, 动力单元价格, 额定功率, 最低消耗, 折价率, 燃料价格, 故障率, 长, 宽, 高, 质量, 大修期, 大修价格, 小修价格, 成熟度, 碳转换系数, 使用年限) VALUES (5, '动力电池系统电机', 'DIAN1', 700000.00, 1800.00, 170.00, 6.00, 500.00, 0.00050, 1450, 900, 1100, 1100.00, 290000, 37000.00, 4800.00, 5.00, 0.00000, 16);
INSERT INTO applicability_evaluation_data.powerunit (id, 动力类别, 动力单元型号, 动力单元价格, 额定功率, 最低消耗, 折价率, 燃料价格, 故障率, 长, 宽, 高, 质量, 大修期, 大修价格, 小修价格, 成熟度, 碳转换系数, 使用年限) VALUES (6, '氢气燃料电池系统电机', 'Q1', 800000.00, 1600.00, 160.00, 5.50, 700.00, 0.00040, 1500, 940, 1180, 1250.00, 300000, 38000.00, 4900.00, 5.00, 0.00000, 17);
INSERT INTO applicability_evaluation_data.powerunit (id, 动力类别, 动力单元型号, 动力单元价格, 额定功率, 最低消耗, 折价率, 燃料价格, 故障率, 长, 宽, 高, 质量, 大修期, 大修价格, 小修价格, 成熟度, 碳转换系数, 使用年限) VALUES (7, '电力柴油混合动力系统', 'H2', 900000.00, 1700.00, 180.00, 4.00, 3206.00, 0.00180, 1580, 950, 1200, 1400.00, 320000, 39000.00, 5300.00, 5.00, 3.20600, 18);
INSERT INTO applicability_evaluation_data.powerunit (id, 动力类别, 动力单元型号, 动力单元价格, 额定功率, 最低消耗, 折价率, 燃料价格, 故障率, 长, 宽, 高, 质量, 大修期, 大修价格, 小修价格, 成熟度, 碳转换系数, 使用年限) VALUES (8, '液化天然气柴油混合动力系统', 'H3', 1000000.00, 2000.00, 160.00, 4.50, 2750.00, 0.00170, 1650, 960, 1220, 1350.00, 340000, 40000.00, 5400.00, 5.00, 2.75000, 19);
INSERT INTO applicability_evaluation_data.powerunit (id, 动力类别, 动力单元型号, 动力单元价格, 额定功率, 最低消耗, 折价率, 燃料价格, 故障率, 长, 宽, 高, 质量, 大修期, 大修价格, 小修价格, 成熟度, 碳转换系数, 使用年限) VALUES (9, '氢燃料电池电力混合动力系统', 'H4', 1100000.00, 1900.00, 140.00, 5.00, 1000.00, 0.00160, 1500, 930, 1160, 1250.00, 310000, 36000.00, 5200.00, 5.00, 0.00000, 23);

INSERT INTO Propeller (螺旋桨型号, 螺旋桨价格,螺旋桨推进类型) VALUES (1, 80000,'固定螺距螺旋桨');
INSERT INTO Propeller (螺旋桨型号, 螺旋桨价格,螺旋桨推进类型) VALUES (2, 300000,'可调螺距螺旋桨');
INSERT INTO Propeller (螺旋桨型号, 螺旋桨价格,螺旋桨推进类型) VALUES (3, 1000000,'方位推进器');
INSERT INTO Propeller (螺旋桨型号, 螺旋桨价格,螺旋桨推进类型) VALUES (4, 250000,'导管螺旋桨');

INSERT INTO applicability_evaluation_data.shaft (id, 轴型号, 轴价格) VALUES (1, '1', 13276.00);
INSERT INTO applicability_evaluation_data.shaft (id, 轴型号, 轴价格) VALUES (2, '2', 14481.80);
INSERT INTO applicability_evaluation_data.shaft (id, 轴型号, 轴价格) VALUES (3, '3', 11128.40);
INSERT INTO applicability_evaluation_data.shaft (id, 轴型号, 轴价格) VALUES (4, '4', 18897.00);
INSERT INTO applicability_evaluation_data.shaft (id, 轴型号, 轴价格) VALUES (5, '5', 10512.00);


