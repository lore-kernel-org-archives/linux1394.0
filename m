From: Martin Fahr <maf@epost.de>
Reply-To: maf.@gmx.de
Subject: unknown symbol: kernel_locked
MIME-Version: 1.0
Message-Id: <200308051637.44268.maf@epost.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug  5 07:38:13 2003
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I compiled linux-2.6-test2-bk5 with Firewire as modules. 
"make modules_install" gets me "ieee1394: unknown symbol kernel_locked". 
This happens only with CONFIG_PREEMPT=ON.
I think this was added between bk2 and bk5.

Hope that helps, 

Martin


