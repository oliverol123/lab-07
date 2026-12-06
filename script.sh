for i in $(seq 1 2);
do
	#remove any previous directories
	rmdir -r "$Testcase${i}Diff/" 2>/dev/null

	#for every dir, create a file for the output of the differences
	#create array of all files in current dir
	files=()

	for file in "Testcase${i}"/*;
	do
		files+=($file)
	done

	#Total number of files
	total_files=${#files[@]}

	#for every pair of files, use diff and record output file if output isn't ""
	for ((j=0; j<total_files; j+=2));
	do
		file1="${files[j]}"
		file2="${files[j+1]}"

		differences=$(diff -u "$file1" "$file2")

		#check if differences is empty, add to directory if not empty
		if [ ! -z "$differences" ];
			then
				cd "Testcase$i"
				filename="${file1%%.:9*}"
				echo $filename
				mkdir -p "Testcase${i}Diff/"
				cd "Testcase${i}Diff/"
				echo "$differences" > "${filename}.txt"
				cd ..
		fi

	done

	#exit directory
done
