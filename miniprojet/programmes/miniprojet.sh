 #!/usr/bin/env bash

FICHIERS=$1
numero=1

if (($# !=1)); then
	echo "cette commande requiert exactement 1 argument" >&2
	exit
fi
> tableau-fr.tsv
while read -r line;
do

	if [[ $line =~ ^https?:// ]]
	then
	   echo "ressemble à une URL valide" 

	else
	   echo "ne ressemble pas à une URL valide"  
	fi

resultat=$(curl -I "$line"|grep "HTTP/2 "| cut -d " " -f 2)
Nmot=$(curl "$line"|wc --words)

echo -e "$numero\t${line}\t$resultat\t$Nmot" >> tableau-fr.tsv
numero=$(expr $numero + 1)
done < $FICHIERS 
