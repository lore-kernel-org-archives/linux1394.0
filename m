Message-ID: <4199F856.C730AB74@mpifr-bonn.mpg.de>
From: Edmund =?iso-8859-1?Q?Nu=DFbaum?= <en@mpifr-bonn.mpg.de>
MIME-Version: 1.0
Subject: Problem solved. Was: IRM on Sony/Samsung Notebook not usable from remote
References: <41948BB3.4050407@mpifr-bonn.mpg.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 16 04:54:05 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

the problem is solved. For allocating isoc channels, I was 
getting the contents of the two channel available registers 
by reading a block of two quadlets.

Block read works, if I read CSRs of the local node. It also 
works if I read CSRs of my beautiful Mindready embedded
boards. But it does not necessarily work in general.

So now I read the two IRM channel available regs by two
seperate async reads. And the world of firewire is fine
again.

Sorry for any inconvenience

eddy nussbaum



