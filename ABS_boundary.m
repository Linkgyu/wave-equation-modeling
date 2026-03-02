function weights=ABS_boundary(nx,nz,abs_rate,abs_thick)
                        % decay rate
lmargin = [abs_thick abs_thick];
rmargin = [abs_thick abs_thick];
weights = ones(nz,nx);
for iz = 1:nz
    for ix = 1:nx
        i = 0;
        j = 0;
        k = 0;
        if (ix < lmargin(1) + 1)
            i = lmargin(1) + 1 - ix;
        end
        
        
                if (iz < lmargin(2) + 1)
                    k = lmargin(2) + 1 - iz;
                end



        if (nx - rmargin(1) < ix)
            i = ix - nx + rmargin(1);
        end
        if (nz - rmargin(2) < iz)
            k = iz - nz + rmargin(2);
        end
        if (i == 0 && j == 0 && k == 0)
            continue
        end
        rr = abs_rate * abs_rate * double(i*i + j*j + k*k );
        weights(iz,ix) = exp(-rr);
    end
end



end