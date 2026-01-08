package com.wslab.applicabilityevaluation.mapper;
import com.wslab.applicabilityevaluation.model.po.Fuel;
import org.apache.ibatis.annotations.Mapper;
import java.util.List;

@Mapper
public interface FuelMapper{

    double findFuelByType(String fuelType);

    List<Fuel> findAll();

}
