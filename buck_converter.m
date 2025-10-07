function dx = buck_converter(t, x, L, R, C, Vin, f, duty)
  
    T = 1/f;
    d = double(mod(t, T) < duty*T);  

    iL = x(1);
    Vc = x(2);
   
    diL = (-1/L)*Vc + (Vin/L)*d;
    dVc = (1/C)*iL - (1/(R*C))*Vc;
    
    dx = [diL; dVc];
end
