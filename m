Message-ID: <4708DF65.20800@s5r6.in-berlin.de>
Date: Sun, 07 Oct 2007 15:30:13 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 0/7] First version of a VHCI driver for juju stack.
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
	<47081C11.4040808@s5r6.in-berlin.de>
	<20071007102101.GV26436@nan92-1-81-57-214-146.fbx.proxad.net>
	<4708C569.4000303@s5r6.in-berlin.de>
	<20071007124700.GX26436@nan92-1-81-57-214-146.fbx.proxad.net>
In-Reply-To: <20071007124700.GX26436@nan92-1-81-57-214-146.fbx.proxad.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Yann Dirson <ydirson@altern.org>
Cc: linux1394-devel@lists.sf.net

Yann Dirson wrote:
> On Sun, Oct 07, 2007 at 01:39:21PM +0200, Stefan Richter wrote:
>> Yann Dirson wrote:
>>>>> - when creating the device for a card, the core seems to create user-visible devices for all
>>>>> nodes on the bus,
>> ...
>>> But what are those devices useful for ?  At
>>> least the juju-patched raw1394_get_port_info only reports those
>>> devices corresponding to local nodes.
>> It's one of the basic differences of the new ABI.  You have got a
>> camcorder attached?  You get a device file for it.  Userspace can now
>> access the camcorder through this device.
> 
> Oh, I see.  Quite interesting - I don't recall seeing this difference
> mentionned before, though.

I think it was discussed sometime during Kristian's announcement of the
new drivers here on the list.  It also was briefly mentioned in
Kristian's merge request to Linus [1] (Per-device device files, letting
userspace set up more finegrained access control) and in the 2.6.22
release notes [2] (Firewire-core can be accessed by userspace
applications via character device files which are created on the fly,
one file for each FireWire device).  But I admit it is somewhat obscure.
 We still have a few "grey areas" in
http://wiki.linux1394.org/Introduction to cover.

[1] http://marc.info/?l=linux1394-devel&m=117805131613730
[2] http://marc.info/?l=linux1394-user&m=118401466928264
-- 
Stefan Richter
-=====-=-=== =-=- --===
http://arcgraph.de/sr/

