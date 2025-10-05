#!/bin/bash

minus=(a b c d e f g h i j k l m n o p q r s t u v w x y z)
minus13=(n o p q r s t u v w x y z a b c d e f g h i j k l m)
caps=(A B C D E F G H I J K L M N O P Q R S T U V W X Y Z)
caps13=(N O P Q R S T U V W X Y Z A B C D E F G H I J K L M)

data="Gur cnffjbeq vf 7k16JArUVv5LxVuJfsSVdbbtaHGlw9D4"
length=${#data}

result=""

for ((j=0;j<$length;j++))
do
	char="${data:j:1}"
	charok=0
	for i in "${!minus[@]}"
	do
		if [[ ${minus[i]} = $char ]]
		then
			result="${result}${minus13[i]}"
			charok=1
			break
		fi
	done

        for i in "${!caps[@]}"
        do
                if [[ ${caps[i]} = $char ]]
                then
			result="${result}${caps13[i]}"
                        charok=1
			break
                fi
        done
	
	if [ $charok -eq 0 ]
	then
		result="${result}${char}"
	fi
done

echo $result
