From: Alois Flammensboeck <alois.flamme@gmx.de>
Subject: registering large address-ranges failes
MIME-Version: 1.0
Message-Id: <200403161253.10320.alois.flamme@gmx.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 16 02:54:19 2004
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hi,
Is there any known bug in libraw1394 rev139 together with ieee1394 
Kernel-Module with arm-patch for kernel 2.4 that registering of 
address-ranges larger than 128 kB will fail immediatly. I have this problem 
and I don't know how to solve. I don't know exactly, but I think that some 
times ago I had the same combination running without these errors. At the 
moment I can exclude that any wrong parameter will be sent to 
raw1394_arm_register (I'm programming in ObjectPascal(Kylix)) because I've 
checked this. With Kernel 2.6 on another machine it is also no problem. But 
on my workstation here with kernel 2.4.22 it will be one.

Thanks in advance
Alois




