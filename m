Subject: Why are firewire writes significantly slower?
Mime-Version: 1.0 (Apple Message framework v553)
From: Ken Offer <koffer@arlut.utexas.edu>
Message-Id: <C7E89AEA-7A15-11D9-8EA9-000393467F1A@arlut.utexas.edu>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  8 13:12:05 2005
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Hi all,

Why doesn't Linux perform near the same speed on firewire writes as 
MacOS X 10.3?  I've noticed Linux is way slower.  I mean significantly 
slower.  One might even say embarrassingly so.

Machine:       PowerPC G4 Xserve
Drive:         FireATA FWB2AA35D

Data Rate      OS
==============================
48.38 MB/s     MacOS X 10.3
29.60 MB/s     Yellow Dog 3.01 with the kernel 2.4.25-ben1 (SMP).

Same machine and drive for both tests.  Granted the file system is 
different (HFS+ vs. XFS), but I would expect the XFS file system to be 
faster than HFS+.

Are the linux drivers simply less efficient?

P.S. - before someone says "install a 2.6" kernel, I've tried.  Yellow 
Dog 4.0 REFUSES to install on a G4 Xserve (the installer croaks with 
"No init found").  I've tried installing a 2.6 kernel under Yellow Dog 
3.01 and I got an illegal memory access in Open Firmware.  So... no joy 
with the 2.6 kernel.

+--------------------------------------------------------------+
| Ken Offer                               Office: 512-835-3859 |
| Email: koffer@arlut.utexas.edu             Fax: 512-835-3259 |
| Applied Research Laboratories, University of Texas at Austin |
+--------------------------------------------------------------+




