## Bandit Wargame

### <ins>Level 0:</ins>

How to use ssh:
```
ssh -p port_no user@host
```

### <ins>Level 1:</ins>

How to use cat:
```
cat file_name
```

### <ins>Level 2:</ins>

Displaying "-" file
Usually "-" means to read input from stdin 
```
cat ./-
```

### <ins>Level 3:</ins>

Displaying file name like --spaces in file name--
Use '' for spaces 
Can also use --, which is the end of options signal
```
cat ./'--spaces in name--'
```

### <ins>Level 4:</ins>

Hidden files always begin with .
Display hidden files using:
```
ls -a 
cat ./...HiddenFile
```

### <ins>Level 5:</ins>

Checking multiple files for password
```
cat ./inhere/-file0{0..9}
```
That was BAAAAAAAAAD  
Rather use file command: It tells us the type of data contianed INSIDE a file    
Human Readable = "ASCII text"   
Other examples include "ELF", "Perl script", "data", etc  
```
cd inhere
file ./*
```

### <ins>Level 6:</ins>

Use find with with appropriate flags 
-size __ = for file size (see man pages for size type)
Negate bash statement with ! 
! -executable
```
find . -size 1033c ! -executable
```