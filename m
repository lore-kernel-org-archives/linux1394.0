Mime-Version: 1.0 (Apple Message framework v619.2)
Message-Id: <e97b41e268f45d3771a089a8cc85c82d@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: (no subject)
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr  5 14:08:16 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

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
My Other Machine runs OSX. But then... so does this one.


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described at
http://www.key.net/disclaimer.htm




