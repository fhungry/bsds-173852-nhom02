# Phân tích bổ sung M4. Chạy bằng Rscript src/analysis_supplement.R
# Hoặc source trong RStudio; nếu không thấy dữ liệu sẽ chọn CSV/XLSX.
args <- commandArgs(trailingOnly=TRUE)
fa <- grep('^--file=', commandArgs(FALSE), value=TRUE)
root <- if (length(fa)) dirname(dirname(normalizePath(sub('^--file=', '', fa[1])))) else getwd()
path <- if(length(args)) args[1] else file.path(root,'data','processed','data_final_da_lam_sach.csv')
if(!file.exists(path)) path <- file.choose()
path <- normalizePath(path)
out <- if(length(args)>=2) args[2] else if(dir.exists(file.path(root,'reports'))) file.path(root,'reports','r_supplement') else file.path(dirname(path),'r_supplement')
dir.create(out,recursive=TRUE,showWarnings=FALSE)
if(tolower(tools::file_ext(path)) %in% c('xlsx','xls')) {
  if(!requireNamespace('readxl',quietly=TRUE)) stop('Cài readxl: install.packages("readxl")')
  dat <- as.data.frame(readxl::read_excel(path)); names(dat) <- make.names(names(dat))
} else dat <- read.csv(path,check.names=TRUE,fileEncoding='UTF-8')
dat <- dat[,!names(dat) %in% c('Patient.ID','Name'),drop=FALSE]
stopifnot(ncol(dat)==9,!anyNA(dat))
names(dat) <- c('Age','Temp','HR','SBP','DBP','BMI','HbA1c','Glu','Status')
v <- names(dat)[1:8]; dat$Status <- sub(' risk$','',as.character(dat$Status))
stopifnot(all(vapply(dat[v],is.numeric,logical(1))),all(is.finite(as.matrix(dat[v]))),nrow(dat)==6058,all(table(factor(dat$Status,levels=c('low','mid','high')))==c(1999,2043,2016)))
writeout <- function(x,n) write.csv(x,file.path(out,paste0(n,'.csv')),row.names=FALSE,fileEncoding='UTF-8')
cfg <- list(Age=c(20,30,38),Temp=c(97.5,99),HR=c(60,90),SBP=c(119,140,160),DBP=c(80,90,100),BMI=c(17,25),HbA1c=c(32,42,47),Glu=c(5.9,6.7))
ref <- c(Age=2,Temp=2,HR=2,SBP=2,DBP=2,BMI=2,HbA1c=2,Glu=2)
makeX <- function(cfg) {
  g <- as.data.frame(lapply(v,function(k) factor(cut(dat[[k]],c(-Inf,cfg[[k]],Inf),right=FALSE,labels=FALSE),levels=c(ref[k],setdiff(seq_len(length(cfg[[k]])+1),ref[k])))))
  names(g) <- paste0(v,'_g'); model.matrix(~.,g)[,-1,drop=FALSE]
}
X <- makeX(cfg)
# Cùng thuật toán chia fold và seed với analysis.R; không đổi thứ tự mẫu.
set.seed(2026)
idx <- lapply(c('high','low'),function(k) which(dat$Status %in% c(k,'mid'))); names(idx)<-c('high','low')
ys <- lapply(names(idx),function(k) as.integer(dat$Status[idx[[k]]]==k)); names(ys)<-names(idx)
folds <- lapply(ys,function(y){f<-integer(length(y));for(cl in 0:1){i<-which(y==cl);f[i]<-sample(rep(seq_len(10),length.out=length(i)))};f})
fit <- function(x,y) glm.fit(cbind(Intercept=1,x),y,family=binomial())
pred <- function(m,x) { b<-m$coefficients;b[is.na(b)]<-0;plogis(drop(cbind(1,x)%*%b)) }
cv <- function(x,y,f) { p<-rep(NA_real_,length(y));for(k in 1:10){te<-f==k;m<-fit(x[!te,,drop=FALSE],y[!te]);p[te]<-pred(m,x[te,,drop=FALSE])};stopifnot(all(is.finite(p)));p }
ratio <- function(a,b) if(b==0) NA_real_ else a/b
auc <- function(y,p){n1<-sum(y==1);n0<-sum(y==0);if(!n1||!n0)return(NA_real_);(sum(rank(p)[y==1])-n1*(n1+1)/2)/(n1*n0)}
metrics <- function(y,p){z<-p>=.5;tp<-sum(z&y==1);tn<-sum(!z&y==0);fp<-sum(z&y==0);fn<-sum(!z&y==1);c(Accuracy=mean(z==y),Recall=ratio(tp,tp+fn),Specificity=ratio(tn,tn+fp),Precision=ratio(tp,tp+fp),NPV=ratio(tn,tn+fn),FPR=ratio(fp,fp+tn),FNR=ratio(fn,fn+tp),F1=ratio(2*tp,2*tp+fp+fn),AUC=auc(y,p),Brier=mean((y-p)^2))}
ps <- lapply(names(idx),function(k) cv(X[idx[[k]],,drop=FALSE],ys[[k]],folds[[k]]));names(ps)<-names(idx)
# 1. KTC percentile bootstrap phân tầng trên cặp nhãn/xác suất OOF cố định.
# Không bao gồm bất định do huấn luyện lại hoặc chọn ngưỡng. Không phải external validation.
set.seed(2027);B<-2000
ci <- do.call(rbind,lapply(names(ps),function(k){y<-ys[[k]];p<-ps[[k]];a<-which(y==0);b<-which(y==1);est<-metrics(y,p);boot<-replicate(B,{i<-c(sample(a,length(a),TRUE),sample(b,length(b),TRUE));metrics(y[i],p[i])});q<-t(apply(boot,1,function(z) if(all(is.na(z))) c(NA,NA) else quantile(z,c(.025,.975),na.rm=TRUE)));data.frame(model=k,metric=names(est),estimate=unname(est),lower=q[,1],upper=q[,2],valid_boot=rowSums(is.finite(boot)))}));writeout(ci,'01_bootstrap_ci')
# 2. Hiệu chuẩn OOF: nhóm xác suất theo phân vị (gộp điểm cắt trùng), Brier và slope/intercept.
cal <- list();calstat<-list()
for(k in names(ps)){y<-ys[[k]];p<-ps[[k]];br<-unique(quantile(p,seq(0,1,.1)));g<-if(length(br)>1) cut(p,br,include.lowest=TRUE) else factor(rep('all',length(p)));t<-do.call(rbind,lapply(split(seq_along(p),g,drop=TRUE),function(i){ci<-binom.test(sum(y[i]),length(i))$conf.int;data.frame(n=length(i),predicted=mean(p[i]),observed=mean(y[i]),lower=ci[1],upper=ci[2])}));cal[[k]]<-data.frame(model=k,t);lp<-qlogis(pmin(pmax(p,1e-8),1-1e-8));m<-glm(y~lp,family=binomial(),control=glm.control(maxit=200));a0<-uniroot(function(a) mean(plogis(lp+a))-mean(y),c(-100,100))$root;calstat[[k]]<-data.frame(model=k,Brier=mean((y-p)^2),intercept=a0,slope=unname(coef(m)[2]),converged=m$converged);png(file.path(out,paste0('02_calibration_',k,'.png')),width=1000,height=1000,res=140);plot(t$predicted,t$observed,xlim=c(0,1),ylim=c(0,1),xlab='Mean predicted probability (OOF)',ylab='Observed proportion',main=paste(k,'vs mid'),pch=19,asp=1);abline(0,1,lty=2);segments(t$predicted,t$lower,t$predicted,t$upper);lines(t$predicted,t$observed);dev.off()}
writeout(do.call(rbind,cal),'02_calibration_bins');writeout(do.call(rbind,calstat),'02_calibration_summary_fixed')
# 3. Fairness theo tuổi; không diễn giải khi mỗi lớp dưới 5 mẫu; không chứng minh công bằng.
fair<-do.call(rbind,lapply(names(ps),function(k){age<-cut(dat$Age[idx[[k]]],c(-Inf,20,30,38,Inf),right=FALSE,labels=c('<20','20-29','30-37','>=38'));do.call(rbind,lapply(levels(age),function(g){i<-which(age==g);y<-ys[[k]][i];p<-ps[[k]][i];ok<-min(sum(y==0),sum(y==1))>=5;m<-if(ok)metrics(y,p) else setNames(rep(NA_real_,10),names(metrics(ys[[k]],ps[[k]])));data.frame(model=k,age=g,n=length(i),positive=sum(y==1),negative=sum(y==0),reliable=ok,as.list(m))}))}));writeout(fair,'03_fairness_age')
# 4. Power: xấp xỉ Wald cho OR của biến nhị phân, dùng giả định p0 và tỷ lệ phơi nhiễm.
# Phân tích độ nhạy thiết kế, KHÔNG phải post-hoc power từ OR quan sát; không điều chỉnh đồng biến.
pow<-function(n,q,p0,OR){p1<-OR*p0/(1-p0+OR*p0);se<-sqrt(1/(n*q*p1*(1-p1))+1/(n*(1-q)*p0*(1-p0)));mu<-abs(log(OR))/se;pnorm(-qnorm(.975)-mu)+pnorm(mu-qnorm(.975))}
power<-expand.grid(model=names(idx),exposure=c(.1,.25,.5),p0=c(.2,.4,.5),OR=c(1.2,1.5,2));power$n<-vapply(power$model,function(k)length(idx[[k]]),integer(1));power$power<-mapply(pow,power$n,power$exposure,power$p0,power$OR);writeout(power,'04_power_scenarios')
# 5. Độ nhạy ngưỡng: bốn kịch bản SBP/FBG.
# Đây là kịch bản kỹ thuật, không phải ngưỡng lâm sàng mới; giữ nguyên fold.
# Lưu OR và KTC Wald cho từng kịch bản; nhóm ít mẫu/alias không diễn giải.
get_or <- function(xx,k,scenario,cc){
  x<-xx[idx[[k]],,drop=FALSE];y<-ys[[k]];m<-glm(y~.,data=as.data.frame(x),family=binomial());sm<-coef(summary(m));ans<-lapply(seq_len(ncol(x)),function(i){
    nm<-colnames(x)[i];a<-sub('_g.*','',nm);g<-as.integer(sub('.*_g','',nm));b<-c(-Inf,cc[[a]],Inf);n0<-sum(x[,i]==1 & y==0);n1<-sum(x[,i]==1 & y==1);nn<-min(n0,n1,sum(dat[[a]][idx[[k]]]>=b[2] & dat[[a]][idx[[k]]]<b[3] & y==0),sum(dat[[a]][idx[[k]]]>=b[2] & dat[[a]][idx[[k]]]<b[3] & y==1));beta<-se<-NA_real_;if(nm %in% rownames(sm)){beta<-sm[nm,1];se<-sm[nm,2]};lo<-exp(beta-1.96*se);hi<-exp(beta+1.96*se);ok<-isTRUE(nn>=5 && is.finite(lo) && lo>0 && is.finite(hi) && se<=10 && m$converged);data.frame(model=k,scenario=scenario,variable=a,group=g,group_lower=b[g],group_upper=b[g+1],ref_lower=b[2],ref_upper=b[3],n0=n0,n1=n1,reliable=ok,OR=if(ok)exp(beta)else NA_real_,lower=if(ok)lo else NA_real_,upper=if(ok)hi else NA_real_)
  });do.call(rbind,ans)
}
scenarios <- list(baseline=cfg,SBP_minus5=cfg,SBP_plus5=cfg,FBG_minus02=cfg,FBG_plus02=cfg)
scenarios$SBP_minus5$SBP[2]<-135;scenarios$SBP_plus5$SBP[2]<-145
scenarios$FBG_minus02$Glu[2]<-6.5;scenarios$FBG_plus02$Glu[2]<-6.9
sens<-list();sor<-list();j<-0;pb<-txtProgressBar(0,10,style=3)
for(nm in names(scenarios)){cc<-scenarios[[nm]];xx<-makeX(cc);for(k in names(ps)){j<-j+1;pp<-if(nm=='baseline')ps[[k]]else cv(xx[idx[[k]],,drop=FALSE],ys[[k]],folds[[k]]);sens[[j]]<-data.frame(model=k,scenario=nm,as.list(metrics(ys[[k]],pp)));sor[[j]]<-get_or(xx,k,nm,cc);writeout(do.call(rbind,sens),'05_threshold_sensitivity');writeout(do.call(rbind,sor),'05_sensitivity_OR');setTxtProgressBar(pb,j);flush.console()}}
close(pb)
# 6. Hạng ma trận và VIF sau phân nhóm; cột hằng/alias báo riêng.
for(k in names(idx)){x<-X[idx[[k]],,drop=FALSE];y<-ys[[k]];m<-glm(y~.,data=as.data.frame(x),family=binomial());vv<-sapply(seq_len(ncol(x)),function(j){z<-x[,j];if(var(z)==0)return(NA_real_);r<-summary(lm(z~.,data=as.data.frame(x[,-j,drop=FALSE])))$r.squared;if(r>=1-1e-10)Inf else 1/(1-r)});writeout(data.frame(variable=colnames(x),constant=apply(x,2,var)==0,aliased=is.na(coef(m)[-1]),VIF=vv),paste0('06_dummy_vif_',k));cd<-cooks.distance(m);writeout(data.frame(row=idx[[k]],cook=cd),paste0('07_cook_',k));writeout(data.frame(n=length(y),rank=m$rank,columns=ncol(x)+1,converged=m$converged,max_cook=if(any(is.finite(cd)))max(cd[is.finite(cd)])else NA_real_,above_4_n=sum(cd>4/length(y),na.rm=TRUE),above_1=sum(cd>1,na.rm=TRUE)),paste0('07_diagnostics_',k))}
# 7. Phân phối 8 biến: KDE, riêng nhiệt độ dùng histogram tỷ lệ theo lớp.
png(file.path(out,'08_distribution.png'),width=2100,height=1050,res=150);par(mfrow=c(2,4),mar=c(4,4,3,1));cl<-c('low','mid','high');co<-c('#2980A0','#E7A63C','#C95050');for(a in v){if(a=='Temp'){br<-seq(floor(min(dat[[a]])),ceiling(max(dat[[a]]))+.5,by=.5);hh<-lapply(cl,function(k)hist(dat[[a]][dat$Status==k],breaks=br,plot=FALSE));plot(NA,xlim=range(br),ylim=c(0,1),xlab=a,ylab='Proportion',main=a);for(i in 1:3){h<-hh[[i]];rect(head(br,-1),0,tail(br,-1),h$counts/sum(h$counts),col=adjustcolor(co[i],.25),border=co[i])}}else{dd<-lapply(cl,function(k)density(dat[[a]][dat$Status==k]));plot(NA,xlim=range(unlist(lapply(dd,`[[`,'x'))),ylim=c(0,max(unlist(lapply(dd,`[[`,'y')))),xlab=a,ylab='Density',main=a);for(i in 1:3){d<-dd[[i]];polygon(c(d$x,rev(d$x)),c(d$y,rep(0,length(d$x))),col=adjustcolor(co[i],.2),border=NA);lines(d,col=co[i])}};if(a=='Age')legend('topright',cl,col=co,lty=1,bty='n',cex=.75)};dev.off()
writeLines(capture.output(sessionInfo()),file.path(out,'sessionInfo.txt'));cat('\nHoan thanh. Ket qua: ',normalizePath(out),'\n')
