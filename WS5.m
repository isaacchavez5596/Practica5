function dxdt = WS5(t, x)
    if t >= 0
        Vin = 1; 
    else
        Vin = 0;
    end
    
    omega_n_sq = 1e8;        
    dos_zeta_omega_n = 5000; 
    K = 2.5;                 
    
    dxdt = zeros(2,1);
    dxdt(1) = x(2);
    dxdt(2) = -omega_n_sq * x(1) - dos_zeta_omega_n * x(2) + K * omega_n_sq * Vin;
end