 #!/usr/bin/env bash

if [ $# -ne 1 ]; then
	echo "le scipt attend 1 argument: le fichier d'URL" 
	exit 1 
fi

FICHIERS=$1
numero=1

echo -e "numero\tURL\tcode HTTP\tencodage\tnombre mots"

while read -r URL;
do

data=$(curl -s -L -i -w "%{http_code}\n%{content_type}" -o ./.data.tmp ${URL})

http_code=$(echo "$data" | head -1)
content_type=$(echo "$data" | tail -1)
encoding=$(echo $content_type | grep -P -o "charset=\S+" | cut -d "=" -f2)

	if [ -z "${encoding}" ]
	then
	   encoding="N/A"

	fi

Nmot=$(cat ./.data.tmp | lynx -dump -nolist -stdin| wc -w)

echo -e "${numero}\t${URL}\t${http_code}\t${encoding}\t${Nmot}" 
numero=$(expr $numero + 1)
done < $FICHIERS 

rm ./.data.tmp
