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

NOTE: ./ refers to curr working directory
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
Rather use file command: 
It reads the specified file/s and reports the type of data contained INSIDE each file    
Human Readable = "ASCII text"   
Other examples include "ELF", "Perl script", "data", etc  
```
cd inhere
file ./*
```

### <ins>Level 6:</ins>

Use find with appropriate flags 
-size __ = for file size (see man pages for size type, eg c = bytes)   
! = Negate bash statement, eg. ! -executable

NOTE:
-exec = allows us to execute another command based on results of find
{} = placeholder for file path found by find
\; = terminator where -exec command ends
```
find ___ -exec [command] {} \;
```
Solution:
```
find . -size 1033c ! -executable -exec file {} \; | grep "ASCII"
```

### <ins>Level 7:</ins>

Use find for user, group and type  
-user = for user name that owns the file
-group = for group name that owns the file
-type = the type of file to search for (RTFM, eg f for file)

NOTE:
1. Redirection chars:
'>' ovewrite
'>>' append
'2>' overwrite to stderr
'2>>' append to stderr

/dev/null = developer's trash can anythind redirected here is automatically deleted  
eg like lava/fire/cactus in minecraft to discard useless items  
```
find / -type f -owner bandit7 -group bandit6 -size 33c 2>/dev/null
```

### <ins>Level 8:</ins>

Find flag next to the word 'millionth'

USE GREP TO FILTER TEXT IN FILES!!!
```
grep '<target>' fileName
```
Solution:
```
grep 'millionth' data.txt
```

### <ins>Level 9:</ins>

Password is a line of text that only occurs once  
ie UNIQUE  
Hence use uniq command which can return return repeated or unique lines of text (Flag: -u)   
NOTE: Must always use SORT with uniq, pipe it :)  
```
sort data.txt | uniq -u
```

### <ins>Level 10:</ins>

Flag is one of the lines of human readable text and is preceeded by one or more =  
Use strings command:  
Searches all the lines in a file and returns all the human readable sequences of chars from the specified file  
```
strings data.txt | grep '='
```

### <ins>Level 11:</ins>

Flag is stored in a file that is encoded in base64  
Hence use base64 command:  
It can decode and encode text from/to base64 RTFM for right flag  
-d decodes bade64  
```
base64 -d data.txt
```

NOTE: How to identify Base64?
- stucture: homogenous blob
- chars: uppercase, lowercase, numbers, +, /
- lenght: multiple 4
- ends with =, == (for padding)

### <ins>Level 12:</ins>

Flag is encoded using ROT13  
Use tr command:  
tr is the translate command that translates a stirng of chars based on a pattern/rule we specify   
NOTE: Usually PIPE | data to tr  
  
ROT13: cipher that shift all letters in alphabet by 13 chars (Ceaser Cipher type shi)  
OG (A-Z): A B C D E F G H I J K L M | N O P Q R S T U V W X Y Z  
ROTATED (N-ZA-M): N O P Q R S T U V W X Y Z | A B C D E F G H I J K L M (Pay attention to how the pattern is defined here)  
similar for lower case
```
cat data.txt | tr 'A-Za-z' 'N-ZA-Mn-za-m'
```

NOTE: How to identify ROTX
- structure: spaces, punctuation remain the same
- chars: capital letters stay in same location
- length: remains the same

### <ins>Level 13:</ins>

Extract password from a hexdump of data that was compressed multiple times.  
Important commands:  
xxd - used to make a hex dump or reverse a hex dump  
gzip - compress and decompress files using Limpel-Ziv coding  
bzip2 - compress and decompress files using Huffman coding  
tar - used to create and extract archives  
file - used to determine file type  

Note this was someehat long process that included the following  
1. file ___ the resulting output file to see the type of compression/archive  
2. cp the output file so it has the correct file extension (gzip = .gz, bzip2 = bz2, tar = .tar)  
3. decompress (-d) or extract (-x) the file   
4. repeat  

NB ALWAYS PIPE TO | file - to see the file type before decompressing/extracting to see the correct extension    
Recall: - is the stdin stream  

Commands:
```
xxd -r hexdump.txt | file -
```
```
gzip -d out.gz | file -
```
```
bzip2 -d out.bz2 | file -
```
```
tar -xf out.tar (optional -C ./output_file) | file -
```

### <ins>Level 14:</ins>

The password for level 14 is in /etc/bandit_pass/bandit14 which is can only be accessed by user bandit 14    
Currently we are bandit13 but we are given the ssh private key for bandit14 hence we must use this to login to bandit24   
Important commands:  
scp = Openssh secure copy file to specified target to my local machine  
ssh = to securely login to remote machine   

Steps:  
1. First scp the sshkey.private to my laptop  
scp -P port_no remote_user@remote_host:/path_to_target /path_to_destination  
2. Then login to bandit 14 using the private key  
ssh -p port_no -i /path_to_private_key remote_user@remote_host  

Note: when using private key we dont need to enter password  

Soln:
```
scp -P 2220 bandit13@bandit.labs.overthewire.org:~/sshkey.private ./
```
```
ssh -p 2220 -i ~/Projects/OTW/bandit/sshkey.private bandit14@bandit.labs.overthewire.org
```

### <ins>Level 15:</ins>

Ok this was very cool  
Get flag by submitting the current levels password to local host on port 30000  

NOTE: local host = 127.0.0.1  

Command: nc (netcat) - mimics both TCP & UDP
- can create a server that listens 
- can also act as client that sends requests

OR USE openssl s_client:

1. Listen Mode: Create server that listens
- IP address (OPTIONAL), nc listens for connection on that specific host ONLY
- Which port to listen on  
```
nc -l 192.168.0.1 8080
```

2. Connect Mode: Act a client to connect to a particular server
- Server's IP address
- Which Port to connect to 
```
nc example.com 80
```

Solutions:
```
nc 127.0.0.1 30000
```
OR
```
openssl s_client -connect 127.0.0.1:30000
```

### <ins>Level 16:</ins>

Similar to previous level, send curr level flag to local host on port 30001 using SSL/TSL encryption
Commands: 
openssl s_client 
ncat --ssl (just a beefier version of nc)

Note: In both cases, each command implements TLS (Transport Layer Security) and (Secure Sockets Layer) to proide secure network connections  

Solutions:
```
ncat --ssl 127.0.0.1 30001
```
```
openssl s_client -connect localhost:30001
```

NOTE:
- BOTH CONNECT USING SSL/TLS PROTOCOLS
- ncat ONLY mimics the exchange of data over networks and is very basic
- openssl s_client -connect provides DETAILED DIAGNOSTICS of the networks connections, ceritificates and cryptographic configs  

### <ins>Level 17:</ins>

MORE COOL STUFF !!! PORT SCANNING ;)
Submit flag to correct port on local host, port range 31000 to 32000  
First find which ports have servers LISTENING on them and secondly it must SPEAK SSL/TLS  
Which port is the right one?  
ANS: use port scanner like (the goat) nmap  
- Listening: nmap state = open  
- Speaks: nmap service = ___   

Important nmap flags:
-p: specify port range using -  
-sV: tells nmap to check each ports Service Version, ie what service the server at that port is running  

Steps:
1. Use nmap to identify the posible port
2. Use ncat/openssl to submit request

Solution:
```
nmap -sV -p 31000-32000 127.0.0.1
```
```
ncat --ssl 127.0.0.1 31790
```

Note: returns private key copy paste into sshkey17.private and chmod permissions  

### <ins>Level 18:</ins>

Finding one line difference btw 2 files  
Command: diff  
- Displays any differences btw 2 files 

Solution:
```
diff password.old password.new
```

### <ins>Level 19:</ins>

.basrc logs you out when you try to ssh into bandit18, flag stored in file called readme
ssh is VERY POWERFUL
NOTE: ssh allows you to login remotely AND EXECUTE COMMANDS REMOTELY by adding them to END of ssh 

Solution:
```
ssh -p 2220 bandit18@bandit.labs.overthewire.org cat readme
```

### <ins>Level 20:</ins>

setuid to access restricted directory  
setuid/setgid (set user identity) flag is a special permission flag that replaces x:  
```
chmod u+s <filename>
```
When set on an executable file:  
Any user able to execute the file will execute it with the privileges of the file's owner (not the user executing it)  

Solution:
```
bandit20-do cat /etc/bandit_pass/bandit20
```

### <ins>Level 21:</ins>

Ok this one is a doozy  
So given a setuid file that does the following:
- CONNECTS to local host on the port specified, ie it acts as a CLIENT
- Then reads a line of text from the connection checks prev level password if correct returns next password

What we got to do:
- Create a server that LISTENS (-l) on a particular port 
- Server must then send the password to the client, ie setuid client
- This is done because the setuid has the correct privileges to check if the password received is correct 
- Recall setuid has access to the next password stored in root dir 
- The setuid will then return the next password if received is correct

How?  
We need to create a server that runs in background *cough cough deamons*
Cuz Linux is amazing we can use JOBS!!! 

Jobs Theory:
- Any process that is currently running is known as a job
- Jobs can run in both the foreground and background
- By defualt they run in foreground and we cant interact with the shell until this particular job is complete
- To create a job that runs in the background end the command with '&'
- When jobs run in the background we can still interact with the terminal while the job runs in well the background

Steps:
1. Create a server on a specific port and preload the message the server should send by piping it with echo
2. Run the setuid

```
echo -n '4pIjcunZ0fK2vmp3IwfG8Vf7VhxD6pOA' | nc -l -p 3000 &
./suconnect 3000
```
Note:  
-n removes newline char in echo  
-l creates listening server  
-p create on which port no  

### <ins>Level 22:</ins>

MAIN IDEA:
- Discover that one cron job stores the next flag in a specific folder on host
- Read the script the cron job excutes to find where the falg is hidden 
- Here the files name and path was explicitly staed in script making it very easy ;)

CRON!!!! CRONY RETURNS???  
What is cron?  
- Cron is a daemon, ie program that runs in background without the user explicitly controlling it 
- It is a time based job scheduler 
- Scheduled job = cron job
- Used to automate (schedule) repetitive tasks
- daemons name originates from titan of time Chronos

How to do it?
- Use crontab, ie cron table
- Crontab allows us to create textfile in which we specify the actions to automate
- cron is the daemon, ie engine that executes jobs in backgroud
- crontab is the specific checklist/sechedule that tell what cron to do

Where? Two main locations:
1. Personal crontabs are stored in: /var/spool/cron/crontabs/<username>
- Belongs to a specific user
2. System wide crontabs are stored in: /etc/cron.d
- used by various software packages, applications or root admin

Contents of crontab: (FOR PERSONAL USER CRON TAB)  
- Every line = Single Scheduled Task (cron job)
- Divided into 2 parts:
1. Time schedule - asterisks or numbers
2. Command to be executed 
eg.  
```
  * * * * * <command to execute>
# | | | | |
# | | | | day of the week (0–6) (Sunday to Saturday; 
# | | | month (1–12)             7 is also Sunday on some systems)
# | | day of the month (1–31)
# | hour (0–23)
# minute (0–59)
```

Contents of crontab: (FOR SYSTEM WIDE FILES)
- Divided into 3 main parts:
1. Time schedule - asterisks or numbers
2. Username - defines the user context, eg what permissions the job executes with (very sneaky lots of possible shannigans!!!) 
3. Command to be executed
```
* * * * * username command
│ │ │ │ │    │
│ │ │ │ │    └─ User context (e.g., bandit24)
│ │ │ │ └────── Day of week (0 - 6)
│ │ │ └──────── Month (1 - 12)
│ │ └────────── Day of month (1 - 31)
│ └──────────── Hour (0 - 23)
└────────────── Minute (0 - 59)
```

Solution:
```
cat /etc/cron.d/cronjob_bandit22
cat /usr/bin/cronjob_bandit22.sh
cat /tmp/t7O6lds9S0RqQh9aMcz6ShpAoZKF7fgv
```
Note:
1. Identify all system wide crontabs in /etc/cron.d
2. View the contents of the crontab for bandit22
3. Read the script that the crontab executes - cronjob_bandit22.sh
4. The script creates file in tmp to store flag

CHMOD:
- 3 digits = 1st -> User, 2nd -> Group, 3rd -> Other
- Each digit is sum of permission values:
- 4 = Read, 2 = Write, 1 = execute 
eg. chmod 644 
1. User: 6 = 4+2 -> Read and write permissions granted 

### <ins>Level 23:</ins>

MAIN IDEA:
- Once again a cron job hides the next flag in file somewhere on the system
- Read the script to identfy where it is hidden, this time the file path is not explicitly given
- The script first creates a unique file name by encoding the user context name of the cronjob
- So replicate the encoding to recreate the file name and path of where the next flag is stored, slightly harder   

Ok have to look inside /etc/cron.d again:  
1. Read the crontab for cronjob_bandit23
2. Read the script that is being executed, ie crontab_job23.sh  
```
#!/bin/bash

myname=$(whoami)
mytarget=$(echo I am user $myname | md5sum | cut -d ' ' -f 1)

echo "Copying passwordfile /etc/bandit_pass/$myname to /tmp/$mytarget"

cat /etc/bandit_pass/$myname > /tmp/$mytarget
```
3. Hence the password is the stored in some file in /tmp/...

Note:
1. md5sum command:
- Calculates and verifies 128-bit MD5 hashes
- MD5 hash acts as a compact uniques digital fingerprint for a file
- This hash is 32-character hexidecimal string representing the file's content
2. cut command:
- Used to extract a specific section from a line of a file or piped input
- -d ' ' = delimiter is whitespace
- -f 1 = specifies which field number to extract, ie extract field 1 

Solution:
```
echo I am user bandit23 | md5sum | cut -d ' ' -f 1
cat tmp/<copy hash produced from prev command>
```
OR use the following script
```
#!/bin/bash

target=$(echo I am user bandit23 | md5sum | cut -d ' ' -f 1)
cat /tmp/$target
```
NB: $(...)
- Allows us to store the ouput/results of commands in a variable
- Without the results are displayed in the terminal 
- Result of echo ... | md5sum | cut ... is stored into target

### <ins>Level 24:</ins>

Summary of Cron Jobs:
- Task scheduler for linux
- Automatically tells the computer to run a specific command/script at a specified time/interval
- The system uses a background service called the cron daemon (crond)
- This daemon constantly checks configuration files called crontab (cron tables) to see what task to do and when 

NB Priviledge Escalation:
- Cron jobs are prime targets for priviledge escaltion
- Every cron job inherits the priveledges of the user who created it 
- So if root created a cron job we've hit the jackpot !!!

MAIN IDEA:
- Priviledge escalation (so cool)
- Jobs under cronjob_bandit24 are executed using bandit24 user context
- So if we can put a job or script in /var/spool/bandit24 it will execute with bandit24's permissions!!!
- Hence we create a script that reads and stores the next flag from where all the flags are stored on the host, ie /etc/bandit_pass/bandit24

Dang level 23 and 24 look so similar I almost skipped it...  
Should not have read ahead lol     
Very cool exploit we have to create a local job and put into /var/spool/cron/crontabs/<username> to carry out the job :)  

Do the same as in level 22 & 23:
1. Identify all system wide crontabs in /etc/cron.d
2. View the contents of the crontab for cronjob_bandit24
3. Read the script that the crontab executes cronjob_bandit24.sh

```
#!/bin/bash

shopt -s nullglob

myname=$(whoami)

cd /var/spool/"$myname"/foo || exit
echo "Executing and deleting all scripts in /var/spool/$myname/foo:"
for i in * .*;
do
    if [ "$i" != "." ] && [ "$i" != ".." ];
    then
        echo "Handling $i"
        owner="$(stat --format "%U" "./$i")"
        if [ "${owner}" = "bandit23" ] && [ -f "$i" ]; then
            timeout -s 9 60 "./$i"
        fi
        rm -rf "./$i"
    fi
done
```
Note: cronjob_bandit24.sh does...
1. Executes any scripts in bandit24's /var/spool using bandit24's permissions
2. Deletes the script after executing it 

Solution: 
1. Create a script to read and store the flag from /etc/bandit_pass/bandit24
2. Copy it into var/spool/bandit24
3. Read the results after a minute 

Note: Useful command mktemp -d 
- Create a temporary dir in /tmp/
- cd into it and use as work space 

```
# first read the system wide crontab in /etc/cron.d and the script it executes
# note the user context is bandit24!
cat /etc/cron.d/cronjob_bandit24
cat /etc/cron.d/cronjob_bandit24 

# create a tmp dir, the script and grant all relevant permissions
mktemp -d 
cd /tmp/tmp.___
nano bandit24_pass.sh
touch password
chmod 777 bandit24_pass.sh
chmod 777 password
chmod 777 /tmp/tmp.___

# copy the script into bandit24's /var/spool/ wait a minute and read password
cp bandit24_pass.sh /var/spool/bandit24/foo
cat password
```

bandit24_pass.sh Script:
```
#!/bin/bash
cat /etc/bandit_pass/bandit24 > /tmp/tmp.___/password
```

### <ins>Level 25:</ins>

This level was SICK!!! (The brute force level)  
Port 30002 on local host is listening for level 24's flag and a unqiue pin from 0000 .. 9999  
Only way to get correct pass is to brute force

Note on ncat:
- ncat can pass a textfile as input when acting a client
- The server will then read contents of the file line by line 

Solution:
1. Make a script that writes to a file all possible passwords
2. Pass this file to ncat command and invert output so it only display the next flag

bf.sh:  
```
#!/bin/bash

for i in {0000..9999}; do 
    echo hVQMk3lJNsmQ7VF3ubyrNNBom7BOgVXv $i >> pass_list.txt
done
```
Then call ncat and grep output:  
```
ncat 127.0.0.1 30002 < pass_list.txt | grep -v "Wrong"
```

Side note:
- Do this in a temporary directorey 
- Use the 'mktemp -d' to create a temp dir in /tmp and cd into it
