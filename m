Message-ID: <20030612042125.91201.qmail@web8102.in.yahoo.com>
From: =?iso-8859-1?q?Balbir=20Singh?= <balbir_mls@yahoo.co.in>
Subject: Bus reset not working after add_host callback is called
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 11 21:22:05 2003
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Hello,

I have a problem, I cannot get a bus reset to happen. Let me explain
in detail.

I am writing a 1394 driver and the hpsb_add_host function, calls
devctl with RESET_BUS after calling my add_host registered callback.
I do not see the bus reset happening (other IEEE1394 devices/nodes,
do not see the bus reset). As a result I am forced to manually
plug/unplug the cables to initiate a bus reset.

I am using ohci1394 and ieee1394 modules from the linux1394 website,
I am using branch 926.

Is there anything specific I need to do inorder to get the bus reset to work?
OR am I missing something obvious?

Thanks,
Balbir

________________________________________________________________________
Missed your favourite TV serial last night? Try the new, Yahoo! TV.
       visit http://in.tv.yahoo.com



