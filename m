From: Take Vos <Take.Vos@vosgames.nl>
Subject: Capture from multible cameras on same firewire card.
MIME-Version: 1.0
Message-Id: <200401162337.35976.Take.Vos@vosgames.nl>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 16 14:39:01 2004
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hello,

I wish to make a capture program that records from 4 DV video cameras at the 
same time. Or from those video<->DV transcoders.

I think I will be able to understand the code to receive it from a single 
camera through the dv1394 driver with mmap().

However I noticed that you have to tell the cameras/transcoders to each use a 
different iso channel, and I haven't found out how to do that.

Could you give me some pointers on how to capture from multible cameras at the 
same time from the same firewire card?

Thank you,
	Take Vos




