use "", clear
encode 城市, generate(city6_id)

putdocx begin
putdocx save "analysis-output.docx", replace 

capture drop X1_2
gen X1_2=X1*X1
capture drop G_2
gen G_2=G*G
 

*Baseline
reg  Y1  X1  b_k1k3 K2  K4  K51  K6  K7
est store m1
reg2docx  m1 using analysis-output.docx,append scalars(N r2(%9.3f) r2_a(%9.3f)) b(%9.3f) t(%7.3f) title("表：基准回归") note(***p<0.01, **p<0.05, *p<0.1)

ivreg2  Y1  b_k1k3  K2  K4  K51  K6  K7 (X1=G)  , first savefp(first)
est store second
outreg2 [first second] using a1.doc, tstat bdec(3) tdec(2) replace
 
reg  Y1 X1 b_k1k3  K2  K4  K51  K6  K7
est store m1
ivreg2  Y1  b_k1k3  K2  K4  K51  K6  K7 (X1=G)  , first 
est store iv
hausman iv m1, constant sigmamore

 reg  Y1  X10  b_k1k3 K2  K4  K51  K6  K7
 est store m2
 reg2docx  m2 using analysis-output.docx,append scalars(N r2(%9.3f) r2_a(%9.3f)) b(%9.3f) t(%7.3f) title("表：稳健性检验-x10-回归") note(***p<0.01, **p<0.05, *p<0.1)


drop _est_*     
est drop _all 
  
*2SLS
ivreg2 Y1 b_k1k3 K2 K4 K51 K6 K7 (X10=G), first
est store first     
est store second     

reg   Y1 X10 b_k1k3  K2  K4  K51  K6  K7 
est store m1
 ivreg2  Y1  b_k1k3  K2  K4  K51  K6  K7  (X10=G) , first 
est store iv
hausman iv m1, constant sigmamore
 