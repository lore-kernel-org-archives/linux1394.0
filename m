Mime-Version: 1.0 (Apple Message framework v619.2)
Message-Id: <eb4fda73c249a7dd07bef15b09adb416@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: How to develop for ieee1394?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  6 15:10:29 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

(This is a redundant post from yesterday, I didn't use a subject then 
though, sorry).

I'm looking for some advice. We are currently using 2.6.2. It was a 
virgin download, patched with svn version 1124 of the driver, and 
compiled by us with our favorite options. For libraw, we've made our 
debian packaging of svn version 139.

We need/want to make the api exposed by raw1394_iso_recv_start() and 
raw1394_iso_recv_init() for RAW1394_DMA_BUFFERFILL mode more robust. 
IIUC, as it is now, it kind of ignores the irq and other arguments when 
in this mode. I think I may be comfortable to at least get going on in 
this. I've looked over the code a bit. We also want to come a little 
more current with 2.6.11/12 and latest releases of libraw.

What I'm not familiar with, is the defacto way one does this kind of 
development? I've downloaded source trees and compiled them, I've used 
the web interface to download the sources for libraw/ieee1394. But I'm 
guessing that those of you who really *develop* this stuff use a setup 
that is a little more fluid/integrated. I'm hoping I can get one of you 
to explain to me how one ought to set their environment up to do this 
kind of development.

TIA

--
Travis Griggs
Objologist
"It had better be a pretty good meeting, to be better than no meeting
at all" -- Boyd K Packer


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described at
http://www.key.net/disclaimer.htm




