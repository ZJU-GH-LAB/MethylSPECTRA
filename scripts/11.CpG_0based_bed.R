options(scipen = 999)
data<-read.table("K562_all_CT.0.03.tsv.gz")
data$start<-data$V2-1
data<-data[data$V4=="CG",]
data<-data[,c(1,8,2,5,6)]
dim(data)

write.table(data,"K562_all_CT.allc.0.03.0base.mCpG.CpG.bed", sep = "\t", quote = FALSE, row.names = FALSE, col.names = FALSE)
