Message-Id: <200401151935.i0FJZowb024773@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: 2.4.23, IDE->FW harddisk, sbp2, and system freeze
In-Reply-To: <1845521.4M3c3cyWT0@spamfreemail.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 15 11:37:04 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 15 Jan, Jens Benecke wrote:
> Jan 15 00:35:18 server kernel: ieee1394: unsolicited response packet
> received - no tlabel match

There have been several posts to linux1394-user where aborted
SCSI commands followed sometimes after a "no tlabel match".

> how can I export removable stuff via NFS, without having to
> restart the NFS server all the time?

Maybe "exportfs -r" after the removeable fs was commented out of
/etc/exports (and before it is unmounted of course)?
-- 
Stefan Richter
-=====-=-=-- ---= -====
http://arcgraph.de/sr/




