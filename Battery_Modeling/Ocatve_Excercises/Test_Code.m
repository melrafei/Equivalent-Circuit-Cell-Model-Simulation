clear;
Motor_rated_maximum_available_torque = 275;
Motor_rated_speed = 4000;
Motor_maximum_speed = 12000;
Wheel_radius = 0.35;
Gearbox_ratio = 12;
Vehicle_equivalent_mass = 2211.6;

function actual_torque = Limiting_acceleration_torque(Motor_rated_speed , Prior_motor_speed, Motor_rated_maximum_available_torque)
   if (Prior_motor_speed <= Motor_rated_speed)
     actual_torque = Motor_rated_maximum_available_torque;
    else
     actual_torque = (Motor_rated_maximum_available_torque * Motor_rated_speed)/Prior_motor_speed;
   endif
end

function actual_acceleration_force = Computing_actual_acceleration_force(actual_torque,Gearbox_ratio,Wheel_radius,aerodynamic_force,rolling_force,grade_force,brake_drag)
  actual_acceleration_force = (actual_torque * Gearbox_ratio / Wheel_radius) - aerodynamic_force - rolling_force - grade_force -brake_drag;
end

function actual_acceleration = Computing_actual_acceleration(actual_acceleration_force,Vehicle_equivalent_mass)
  actual_acceleration = actual_acceleration_force/Vehicle_equivalent_mass;
end

function actual_motor_speed = actual_motor_speed(test_speed , Gearbox_ratio, Wheel_radius,Motor_maximum_speed)
  motor_speed_in_RPM = (test_speed * Gearbox_ratio * 60) /(2* pi * Wheel_radius);
  actual_motor_speed = min(Motor_maximum_speed , motor_speed_in_RPM);
end

function actual_vehicle_speed = actual_vehicle_speed(actual_motor_speed , Wheel_radius, Gearbox_ratio)
  actual_vehicle_speed = (actual_motor_speed * 2 * pi  * Wheel_radius) / (60 * Gearbox_ratio);
end

Prior_motor_speed = 5000
actual_torque = Limiting_acceleration_torque(Motor_rated_speed , Prior_motor_speed, Motor_rated_maximum_available_torque)
disp(actual_torque);

aerodynamic_force = 6;
rolling_force = 180;
grade_force = 550;
brake_drag = 0;

actual_acceleration_force = Computing_actual_acceleration_force(actual_torque,Gearbox_ratio,Wheel_radius,aerodynamic_force,rolling_force,grade_force,brake_drag)
disp(actual_acceleration_force);

actual_acceleration = Computing_actual_acceleration(actual_acceleration_force,Vehicle_equivalent_mass)
disp(actual_acceleration);

test_speed = 20;
actual_motor_speed = actual_motor_speed(test_speed , Gearbox_ratio, Wheel_radius,Motor_maximum_speed)
disp(actual_motor_speed);

actual_vehicle_speed = actual_vehicle_speed(actual_motor_speed , Wheel_radius, Gearbox_ratio)
disp(actual_vehicle_speed);







