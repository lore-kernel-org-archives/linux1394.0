Message-Id: <200211021621.gA2GLheW016129@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2util_allocate_write_request_packet errors in 2.4.20pre11
In-Reply-To: <20021102151422.A27697@suse.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov  2 08:32:05 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: olh@suse.de, bcollins@debian.org

On  2 Nov, Olaf Hering wrote:
> ohci1394: $Rev$ Ben Collins <bcollins@debian.org>

The Rev number is missing. It should be there in tarballs from
linux1394.org as well as in sources downloaded by the svn client.

> ieee1394: Node added: ID:BUS[00:1023]  GUID[00000000100036e0]  [Unknown] ("DViCO" )
[...]
> ieee1394: sbp2: aborting sbp2 command
> Read (10) 00 00 78 00 40 00 00 08 00
> ieee1394: sbp2: aborting sbp2 command
> Read (10) 00 01 dc 00 c8 00 00 08 00

FYI, I see other problems with the DViCO Momobay and newer 1394
driver revisions. I have yet to track down in which version these
problems were introduced. These are *not* SCSI read/write
failures here but very different problems apparently in nodemgr.
I will post a desription when I had time to thoroughly examine
them. --- I just wanted to notice it here because
- these problems arise only with the DViCO drive, not with my 3
  other 1394 devices,
- they show interesting differences in the ieee1394 base drivers
  behaviour, depending on the kind of low level driver I use:
  ohci1394 or ohci1394_cb, both with the same CardBus card.
  (This considered, the question is what would happen on different
  platforms: I have i386, you have ppc...)

IOW: There seems to be a bug in ieee1394 that is triggered by
some irregular behaviour of the DViCO drive, and that shows
qualitatively *very* different symptoms with only slightly
different low level drivers.

> ide_pmac: Set PIO timing for mode 4, reg: 0x1090014a

Does ieee1394 interfere with ide_pmac?? 
-- 
Stefan Richter
-=====-=--=- =-== ---=-
http://arcgraph.de/sr/




