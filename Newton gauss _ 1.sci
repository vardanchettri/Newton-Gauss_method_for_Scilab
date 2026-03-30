//// Load symbolic module
//atomsInstall("symbolic")  // for diff the function 
//atomsLoad("symbolic")


//generating gauss function




A = 5//Constant function
a = (-10:0.1:10)'
Mean= 0
Sigma =0.9
expo =-(a-Mean).^2/(2*(Sigma*Sigma))
fn_y = A*(exp(expo))

//disp(fn_y)

//plot(a, fn_y,'red' )  







//generating error 




er = grand(length(a),1,'nor',-0.05,0.5)
//disp(er)
DATA =fn_y-er 
  








//================================== Main Code ; Newton Gauss Method =============


//f = fn_y
//y = DATA
//
//U = ((y-f)' *(y-f))

//disp(U)

//df_dmu = fn_y .* ((a - Mean) ./ (Sigma^2))
//
//df_dsigma = fn_y .* (((a - Mean).^2) ./ (Sigma^3))
//
//Z = [df_dmu df_dsigma]





//==================//Guess//


mu = 2;       
sigma = 1;

//f_model = A * exp(-((a - mu).^2) ./ (2*sigma^2))
//
//
//df_dmu = f_model .* ((a - mu) ./ (sigma^2))
//df_dsigma = f_model .* (((a - mu).^2) ./ (sigma^3))     
//Z = [df_dmu df_dsigma]
//
//disp(Z) //ok working Z //
//
//Z_trans = Z'


for k = 1:5
    

    f_model = A * exp(-((a - mu).^2) ./ (2*sigma^2))

    r = DATA - f_model

    df_dmu = f_model .* ((a - mu) ./ (sigma^2))
    df_dsigma = f_model .* (((a - mu).^2) ./ (sigma^3))

    Z = [df_dmu df_dsigma]
    Z_trans = Z'

    delta = inv(Z_trans * Z) * Z_trans * r

    mu = mu + delta(1)
    sigma = sigma + delta(2)

end

plot(a, DATA, 'yo');

plot(a,f_model,'red')






 


    


