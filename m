From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: SCSI Hotplug Patch?
Message-ID: <NDBBLGIKBJENLAMOLFHGAEBNCLAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030709134056.GL5830@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  9 09:57:02 2003
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>, Linux-1394-Users <linux1394-user@lists.sourceforge.net>

>
> Look for SBP2_USE_SCSI_ADDREM_HACK.
>

Ben,
   Sorry...two problems for the dense, non-programmer:

1) The patch doesn't apply using my standard command. Must be wrong I guess.

[root@jack2 linux]# pwd
/usr/src/linux
[root@jack2 linux]# ls ..
linux  linux-2.4  linux-2.4.18-14  linux-2.4.21  redhat  scsi_add_rem.diff
[root@jack2 linux]# patch -p0 <../scsi_add_rem.diff
patching file drivers/scsi/scsi.c
patch: **** malformed patch at line 7: }

[root@jack2 linux]#

2) Am I in the right place looking for your define?
(/usr/src/linux/drivers/ieee1394) This is 2.4.21. I know you work mostly
with newer kernels. What am I doing wrong?

[root@jack2 ieee1394]# pwd
/usr/src/linux/drivers/ieee1394
[root@jack2 ieee1394]# grep USE_SCSI *.h
[root@jack2 ieee1394]# grep USE_SCSI *.c
[root@jack2 ieee1394]# cd ../scsi
[root@jack2 scsi]# grep USE_SCSI *.c
[root@jack2 scsi]# grep USE_SCSI *.h
[root@jack2 scsi]#
[root@jack2 scsi]# cd ../ieee1394
[root@jack2 ieee1394]# ls
amdtp.c           highlevel.c              Makefile
amdtp.h           highlevel.h              nodemgr.c
amdtp.o           highlevel.o              nodemgr.h
cmp.c             hosts.c                  nodemgr.o
cmp.h             hosts.h                  ohci1394.c
cmp.o             hosts.o                  ohci1394.h
Config.in         ieee1394_core.c          ohci1394.o
csr.c             ieee1394_core.h          pcilynx.c
csr.h             ieee1394_core.o          pcilynx.h
csr.o             ieee1394.h               raw1394.c
dma.c             ieee1394_hotplug.h       raw1394.h
dma.h             ieee1394-ioctl.h         raw1394.o
dma.o             ieee1394.o               raw1394-private.h
dv1394.c          ieee1394_transactions.c  sbp2.c
dv1394.h          ieee1394_transactions.h  sbp2.h
dv1394.o          ieee1394_transactions.o  sbp2.o
dv1394-private.h  ieee1394_types.h         video1394.c
eth1394.c         iso.c                    video1394.h
eth1394.h         iso.h                    video1394.o
eth1394.o         iso.o
[root@jack2 ieee1394]# grep USE_SCSI *.h
[root@jack2 ieee1394]# grep USE_SCSI *.c
[root@jack2 ieee1394]# cd ../scsi
[root@jack2 scsi]# grep USE_SCSI *.c
[root@jack2 scsi]# grep USE_SCSI *.h
[root@jack2 scsi]#

   Sorry for being so dense. I'm not a software guy.
Mark





