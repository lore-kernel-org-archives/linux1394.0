Date: Sat, 13 Aug 2011 17:42:13 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: core: handle ack_busy when fetching the 
	Config ROM
Message-ID: <20110813174213.75cb0e3f@stein>
In-Reply-To: <courier.000000004E467F0E.000002E6@p600.netmaster.dk>
References: <1397386.z0JjEZQvmx@nano> <20110731125156.13208bf5@stein>
	<2551171.bEa9yiqdyn@nano> <20110803133711.00419e7b@stein>
	<20110804212034.223d3a07@stein> <20110804214632.66293d43@stein>
	<20110804232458.1fccc379@stein> <20110807152018.44efbff0@stein>
	<courier.000000004E4656E1.00007EEC@p600.netmaster.dk>
	<20110813140914.61c5b847@stein>
	<courier.000000004E467F0E.000002E6@p600.netmaster.dk>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: tps <tps@netmaster.dk>
Cc: linux1394-devel@lists.sourceforge.net, =?UTF-8?B?UmVuw6k=?= Fritz <rene@colorcube.de>

On Aug 13 tps wrote:
> I did the 'echo 3 . . .' before I turned on the Panasonic AG-EZ30 and then 
> I did `dvgrab -noavc -card 0`. That did not put more info into `dmesg` when 
> I ran `dvgrab -noavc -card 0` 
> 
> Here is dmesg: 
> 
> [  692.276072] firewire_ohci: AT spd 0 tl 07, ffc1 -> ffc0, ack_pending , QR req, fffff000043c
> [  692.283773] firewire_ohci: AR spd 0 tl 07, ffc0 -> ffc1, ack_complete, QR resp = 10575073
> [  692.284070] firewire_core: created device fw1: GUID 0080458010575073, S100
> [  706.318608] dvgrab[1898]: segfault at 5ed8f23c ip 0806c8b2 sp b05cb070 error 4 in dvgrab[8048000+3e000]

So there was no FireWire traffic involved up until the segfault.
Try "strace dvgrab -noavc -card 0" then.
-- 
Stefan Richter
-=====-==-== =--- -==-=
http://arcgraph.de/sr/



