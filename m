Message-ID: <4417DDE2.3040204@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] Broken SBP-2 devices
References: <m33bhll3k9.fsf_-_@localhost.localdomain> <4416B19F.7040601@s5r6.in-berlin.de> <m3irqhxjw1.fsf@localhost.localdomain> <4416E069.9000702@s5r6.in-berlin.de> <m3d5goy7yw.fsf@localhost.localdomain> <44175A18.3040008@s5r6.in-berlin.de> <20060315084446.GB4128@pirates.ivistar.de>
In-Reply-To: <20060315084446.GB4128@pirates.ivistar.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 15 01:28:03 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andreas Micklei <andreas.micklei@ivistar.de>
Cc: Mathieu Chouquet-Stringer <ml2news@free.fr>, linux1394-devel@lists.sourceforge.net, bcollins@debian.org

Andreas Micklei wrote:
> For the record. I have a 3rd gen iPod which I regularly sync with gtkpod
> via 1394. I had even Linux installed on the iPod half a year ago or so,
> doing all the repartitioning and stuff from my gentoo box.
> 
> I haven't really followed this thread (I only briefly scan this
> mailinglist), so I am not sure if I understand the reported symptoms
> correctly.

When the sd driver (for SCSI HDDs) starts up, it reads the disk size by
the READ_CAPACITY command. Some devices have an off-by-one bug, they
report one sector too many. It seems all USB iPods do this, and
obviously Mathieu's USB+FireWire iPod does this also when connected via
FireWire.

I actually don't know what happens if a preformatted iPod is used with a
wrong sector count in sd_mod. Of course if one would try to repartition
it under Linux, the actual disk limits would be exceeded.

>From what I remember of past reports from iPod users and from what can
be seen in the compatibility data base at www.linux1394.org, this has
never been a problem before. Maybe it's because
 - previous iPods don't have this bug
or
 - older kernels determined the disk size differently
or
 - nobody tried to use affected iPods in a way which would lead to read
   or write commands to the very last sector.

> However if there is anything I can check let me know.

Could you post the content of
/sys/bus/ieee1394/devices/${GUID_OF_IPOD}-0/model_id when you use it the
next time? Please also load sbp2 once with "modprobe sbp2
force_inquiry_hack=1" and post the iPod's firmware_revision which is
then printed in dmesg when sbp2 logs in. And which was the latest kernel
you ever used with the iPod?

Thanks in advance if you could take the time.

(Mathieu, please post the firmware_revision of your iPod too.)
-- 
Stefan Richter
-=====-=-==- --== -====
http://arcgraph.de/sr/



