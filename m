Message-ID: <426162AA.40901@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ohci1394: tlabels misprinted in DBGMSG
References: <42558B72.5040408@s5r6.in-berlin.de> <4260D53F.4000007@s5r6.in-berlin.de>
In-Reply-To: <4260D53F.4000007@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 16 12:10:07 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> -				(cond_le32_to_cpu(d->spb[length/4-1], ohci->no_swap_incoming)>>10)&0x3f);
> +				(cond_le32_to_cpu(d->spb[0], ohci->no_swap_incoming)>>10)&0x3f);

I just realized we discussed this already in January. I actually had 
forgotten about it. The patch I posted at that time was incorrect.
http://marc.theaimsgroup.com/?l=linux1394-devel&m=110547896425005

Please apply this new patch (to 2.6 and 2.4). The current logging is 
plainly wrong as everybody can verify quickly. Witness the bogus debug 
logs that are coming in at linux1394-{devel,user} all the time.
-- 
Stefan Richter
-=====-=-=-= -=-- =----
http://arcgraph.de/sr/



