Message-Id: <200402291503.i1TF3O79018956@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: trunk drivers freeze during/after init
In-Reply-To: <20040229135742.GA2416@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 29 07:16:00 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

On 29 Feb, Ben Collins wrote:
> I can only find one other user of ctor's and it only did a memset.
> Can you try the attached patch?
[...]
> +static void hpsb_packet_ctor(void *data, kmem_cache_t *hpsb_pkt_cache, unsigned long flags)
>  {
[...]
> +	memset(data, 0, sizeof(struct hpsb_packet));
>  }

With this patch, sbp2 seems to be unable to send packets.
The following lines appear:

Feb 29 15:43:53 shuttle kernel: sbp2: $Rev: 1172 $ Ben Collins <bcollins@debian.org>
Feb 29 15:43:53 shuttle kernel: scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
Feb 29 15:44:14 shuttle kernel: ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
Feb 29 15:44:14 shuttle kernel: sbp2: probe of 0001d2000003534e-0 failed with error -16

But no indication that any packet was sent after sbp2 was loaded.
(Verbose logging is on.)

It only works with the memset back in hpsb_alloc_packet().
[Beware: must be memset(packet,... there of course , not
memset(data,...] The ctor callback is then obsolete of course.
-- 
Stefan Richter
-=====-=-=-- --=- ===-=
http://arcgraph.de/sr/




