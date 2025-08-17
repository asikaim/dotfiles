
# Persistent local customizations
include PROFILE.local
# Persistent global definitions
include globals.local


# Basic app permissions
net none
nodvd
nogroups
nonewprivs
noroot
nosound
notv
nou2f
novideo
protocol unix

caps.keep sys_chroot,sys_admin
caps.keep sys_admin


# Allow writing to specific directories
whitelist /mnt/data/docs/logseq
noblacklist /mnt/data/docs/logseq
read-write /mnt/data/docs/logseq

# Config and Cache
whitelist ${HOME}/.config/Logseq
mkdir ${HOME}/.config/Logseq
whitelist ${HOME}/.cache/Logseq
mkdir ${HOME}/.cache/Logseq

# Temp Directory
whitelist ${HOME}/tmp/dl/
mkdir ${HOME}/tmp/dl


# Additional LogSeq directories
whitelist ${HOME}/.logseq
whitelist ${HOME}/logseq
whitelist /opt/logseq-desktop
whitelist ${HOME}/docs/logseq
