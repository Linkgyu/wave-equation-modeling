function [ivp]=padding(vp,mnx,mnz,abs_thick,order,USE_PML_ZMAX)
if (USE_PML_ZMAX==1)
    ivp=zeros(mnz+abs_thick*2,mnx+abs_thick*2);
    ivp(abs_thick+1:abs_thick+mnz,abs_thick+1:abs_thick+mnx)=vp;
     
    for ii=1:abs_thick
        ivp(ii,:)=ivp(abs_thick+1,:);
        ivp(abs_thick+mnz+ii,:)=ivp(abs_thick+mnz,:);
        ivp(: ,ii)=ivp(:,abs_thick+1);
        ivp(:,abs_thick+mnx+ii)=ivp(:,abs_thick+mnx);
    end 
    
else
    ivp=zeros(mnz+abs_thick+order,mnx+abs_thick*2);
    ivp(order+1:order+mnz,abs_thick+1:abs_thick+mnx)=vp;
    for ii=1:order
        ivp(ii,:)=ivp(order+1,:);
    end
    for ii=1:abs_thick
        ivp(: ,ii)=ivp(:,abs_thick+1);
        ivp(:,abs_thick+mnx+ii)=ivp(:,abs_thick+mnx);
    end
    for ii=1:abs_thick
        ivp(mnz+ii+order,:)=ivp(order+mnz,:);
    end
end
end