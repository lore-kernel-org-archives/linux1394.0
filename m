Message-ID: <002601c295b3$9b6de3b0$4df02e93@snu.ac.kr>
From: "???" <mcjunkie@malgn.com>
Subject: HDD failure notification in RAID using 1394..
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 26 17:25:07 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm using RAID 1(mirroring)  system with 1394 interface & linux software
RAID.
As you know, IDE HDD connected by 1394 is regardes as SCSI HDD in linux
When a HDD of RAID is broken(disk failure), it must be replaced with new
HDD.
Is there any way to know which HDD is broken except feeding command like
cat /proc/scsi/scsi/ or 'cat /proc/mdstat'?






