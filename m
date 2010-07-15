Message-ID: <4C3ED2C5.2030903@s5r6.in-berlin.de>
Date: Thu, 15 Jul 2010 11:20:05 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire-cdev extensions: broadcast writes permission, PHY packets,
	get_request_info, and more
References: <20100511161302.GB11700@redhat.com>	<4BE99E10.9090203@s5r6.in-berlin.de>
	<20100511190400.GA17282@redhat.com> <4BEA5C30.5030202@ladisch.de>
	<4BEA6266.7060105@s5r6.in-berlin.de> <4BF10F08.20204@ladisch.de>
	<4C1536C7.2070400@s5r6.in-berlin.de> <4C1633FB.4020805@ladisch.de>
	<4C37041E.9000507@s5r6.in-berlin.de>
In-Reply-To: <4C37041E.9000507@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>, =?ISO-8859-1?Q?Sebastian_Sch=FCppel?= <sebastian.schueppel@etit.tu-chemnitz.de>

Stefan Richter wrote:
> Clemens Ladisch wrote on 2010-06-14:
>> For changing the cap count from userspace, being able to disable the
>> core's gap count logic would be useful.  (Or a separate ioctl/sysfs
>> file/whatever to set the gap count, so that the kernel could send it
>> automatically before/after bus resets.)
> 
> For now, you can disable firewire-core's gap count optimization by
> inserting a 1394b repeater node into the bus. ;-)

Correction:  No, this does not disable gap count "optimization":

	if (card->bm_retries++ < 5 &&
	    (card->gap_count != gap_count || new_root_id != root_id))
	     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
		do_reset = true;

will cause the core to force the gap count back to 63 whenever a
self-ID-complete event with a lower gap count occurred on a bus with
beta repeaters.
-- 
Stefan Richter
-=====-==-=- -=== -====
http://arcgraph.de/sr/



