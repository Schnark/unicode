#sed -f unicodeData.sed < UnicodeData.txt > UnicodeData.modified.txt
1 {
	s/^/#THIS IS NOT THE ORIGINAL UnicodeData.txt!\n/
}

/First>/ {
	s/;.*$/../
	N
}
/Last>/ {
	s/\n//
	s/, Last//
}