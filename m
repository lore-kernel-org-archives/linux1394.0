Message-Id: <200502080836.j188aCPA027794@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
Subject: Re: sbp2: sync message after unplug
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  8 00:38:03 2005
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Randy.Dunlap wrote:
> I saw this today after unmounting and disconnecting a firewire drive
> on 2.6.11-rc3:
> 
> ieee1394: Node changed: 0-01:1023 -> 0-00:1023
> ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[00063a27d4000013]
> Synchronizing SCSI cache for disk sda:

There was one other report of this at linux1394-user on November 17:
http://marc.theaimsgroup.com/?m=110072226923137
Why should there be any SCSI commands issued after 'umount' (which is
supposed to include a 'sync')?
-- 
Stefan Richter
-=====-=-=-= --=- -=---
http://arcgraph.de/sr/




