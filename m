Message-ID: <45058657.8030206@s5r6.in-berlin.de>
Date: Mon, 11 Sep 2006 17:52:55 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2 driver error handling
References: <BAY120-DAV153D0B43585F95BCD29A74B02A0@phx.gbl>
	<450582B4.9090201@s5r6.in-berlin.de>
In-Reply-To: <450582B4.9090201@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: will <nodenet@hotmail.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
>> 1.	Read errors from the drive are fed back in the most complete and
>> accurate fashion
> 
> This happens at the SCSI level. Sbp2 is not involved.

(Well, sbp2 /is/ involved: It just passes the status and sense data on
upwards the SCSI stack.)

PS: This comment at the top of sbp2.c

 * Current Issues:
 *
 *      - Error Handling: SCSI aborts and bus reset requests are handled
somewhat
 *        but the code needs additional debugging.

is somewhat outdated. SCSI aborts work --- but most of the command
aborts that users see should not happen in the first place; these are
IMO issues with how commands are sent.

Bus reset handling is not a matter for your application, except if you
wish to plug other FireWire devices in and out while you access the
jukebox. In general, more graceful handling of FireWire bus resets,
particularly during ongoing transfers, is desirable and I hope there
will be positive results in this area when I brush up the handling of
ORB lists and of 1394 transactions. Ultimately though the target's
robustness WRT bus reset handling is very important too.
-- 
Stefan Richter
-=====-=-==- =--= -=-==
http://arcgraph.de/sr/



