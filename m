Message-Id: <200401181509.i0IF9oSw023868@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: 2.4.23, IDE->FW harddisk, sbp2, and system freeze
In-Reply-To: <1111751.FixsUqMoOm@spamfreemail.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 18 07:11:00 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: jens-usenet@spamfreemail.de
Cc: linux1394-devel@lists.sourceforge.net

On 18 Jan, Jens Benecke wrote:
>> Only thing I can suggest is trying to set sbp2_serialize_io=1 or
>> sbp2_max_speed=1 and see if that helps.
[...]
> unfortunately, it doesn't help :-(

This is consistent with some other reports on linux1394-user
concerning recent 2.4 variants (from 2.4.22 onwards I guess).

> I tried 2.6.1 on a different machine and it seems to work (no timeouts). 
> But 2.4.23 doesn't.
> 
> I can detect it, partition it, format the partitions, mount the partitions,
> write stuff to the partitions, but as soon as I try to read from them
> (using Konqueror or 'mc'), I get timeouts.
[...]
> ieee1394: unsolicited response packet received - no tlabel match
[...]

Which patches are in the kernel (from debian unstable)?
Could one of them affect ieee1394 transactions?
What if you take vanilla kernel.org sources?

What if you downgrade linux/drivers/ieee1394 to Rev 906 (the one
that came with kernel 2.4.21)? You can get it e.g. this way:
http://www.linux1394.org/viewcvs/ieee1394/branches/linux-2.4/?rev=906
-- 
Stefan Richter
-=====-=-=-- ---= =--=-
http://arcgraph.de/sr/




