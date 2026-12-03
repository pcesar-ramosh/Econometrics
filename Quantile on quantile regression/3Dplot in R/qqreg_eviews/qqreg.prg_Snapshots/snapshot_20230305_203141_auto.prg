xopen(type=m, case=lower)

xput coefmatrix
xput taus
xrun "fig1=figure;"
xrun "surf(taus,taus,coefmatrix(1:19,:))"
xrun "print(fig1, 'Coef1','-djpeg','noui')"

xrun "fig2=figure;"
xrun "surf(taus,taus,coefmatrix(20:38,:))"
xrun "print(fig2, 'Coef1','-djpeg','noui')"

xrun "fig3=figure;"
xrun "surf(taus,taus,coefmatrix(39:57,:))"
xrun "print(fig3, 'Coef1','-djpeg','noui')"

