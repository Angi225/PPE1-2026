 #!/usr/bin/env bash

if [ $# -ne 1 ]; then
	echo "le scipt attend 1 argument: le fichier d'URL" 
	exit 1 
fi

FICHIERS=$1
numero=1

echo "<html>
<head>
<title>Tableau HTML</title>
</head>
<body>
<table>
<tr><th>numero</th><th>URL</th><th>code HTTP</th><th>encodage</th><th>nombre mots</th></tr>"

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


echo "<tr><td>${numero}</td><td>${URL}</td><td>${http_code}</td><td>${encoding}</td><td>${Nmot}</td></tr>"
numero=$(expr $numero + 1)
done < $FICHIERS 
echo "</table>
</body>
</html>"
rm ./.data.tmp
