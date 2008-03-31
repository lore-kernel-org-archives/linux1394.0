Message-ID: <47F09EB1.7010601@s5r6.in-berlin.de>
Date: Mon, 31 Mar 2008 10:20:01 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Race between fw_send_request and fw_flush_transactions?
References: <200803080239.20048.jwilson@redhat.com>
	<47D2C1C9.3090302@s5r6.in-berlin.de>
	<47D4482F.5020008@s5r6.in-berlin.de>
In-Reply-To: <47D4482F.5020008@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote on 2008-03-09:
>> I found a hardware combination here which is "giving up on config rom" 
>> all the time when I plug a certain bus powered device into a hub.  The 
>> failures happen with RCODE_CANCELLED at different seemingly random ROM 
>> indexes.
...
>   - If I plug the speakers in while the drivers are already loaded,
>     I get
>       - a self ID complete event with gap count = 63 everywhere,
>       - bus manager setting gap count 7 and resetting the bus,
>       - a self ID complete event with gap count = 7 everywhere,
>       - a self ID complete event with gap count = 7 in the speakers
>         but gap count = 63 in all other PHYs
>         (this bus reset was initiated by the speakers' PHY, even
>         though it neither is nor attempted to become root node),
>       - config ROM read attempts which fail.
> 
> So the problem with my setup is most likely the difference between gap 
> counts.

Just to wrap this up:  This was caused by the initial version of my 
patch 'reread config ROM when device reset the bus' and has been fixed 
in the last update of that patch, posted on March 24 as 'amendment to 
"reread config ROM when device reset the bus"'.
-- 
Stefan Richter
-=====-==--- --== =====
http://arcgraph.de/sr/



