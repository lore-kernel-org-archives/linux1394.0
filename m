Message-ID: <20030523061814.79066.qmail@web8102.in.yahoo.com>
From: =?iso-8859-1?q?Balbir=20Singh?= <balbir_mls@yahoo.co.in>
Subject: Re: An idea for the nodemgr
In-Reply-To: <1053651131.589.4164.camel@stevek>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May 22 23:19:08 2003
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Ben Collins <bcollins@debian.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Hello, Steve,

> I'm looking at converting eth1394 to use the EUI (aka GUID) for the
> hardware address and have some driver specific data that needs to be
> associated with the GUID and would persist across bus resets for nodes
> that were not removed.
> 

I am a newbie with 1394, but why would you want to associate driver specific
data with a GUID. Its time ieee1394 supported a mac address scheme, the problem
is that addresses on XIP and Linux seem to clash (I saw this just two days
ago).  Anyway, being able to update the configROM dynamically (which you plan
to implement) is a good thing. In addition, do you have any thoughts on mapping
the GUID (8 bytes) to Mac address  (6 bytes).

I have something in mind (just a thought)
Both the 1394 GUID and Mac address contain vendor specific id's. We can
maintain a mapping of 1394 vendor to Mac address vendor mapping. Hopefully
there won't be more 1394 vendors than ethernet vendors. In addition for
vendors producing both the 1394 and ethernet chipsets, lets use their
ethernet vendor id in the mapping. Does this sound ok.

So assuming that first two bytes of our Mac address come from the vendor,
we are left with four bytes to fill. I suggest we use the chip_id_hi
and the first, third and fourth byte of chip_id_lo. If there are still
clashes, we can solve them at ARP time.

Comments, (remember I am still a newbie :))
Balbir

________________________________________________________________________
Missed your favourite TV serial last night? Try the new, Yahoo! TV.
       visit http://in.tv.yahoo.com



