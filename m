Message-ID: <3E66F156.9010502@exavio.com.cn>
From: Peter Yao <peter@exavio.com.cn>
MIME-Version: 1.0
Subject: bug in ohci1394.c?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 22:58:23 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

In 'ohci_soft_reset()@ohci1394.c', soft reset completion
checking should wait until the bit turns to 0. So i think line
"	if (reg_read(ohci, OHCI1394_HCControlSet) & 0x00010000)"
should be changed to
"       if (!(reg_read(ohci, OHCI1394_HCControlSet) & 0x00010000))".




