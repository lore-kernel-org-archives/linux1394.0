Message-Id: <200305202205.h4KM58aQ019699@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2 hotplugging
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 20 15:06:02 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On  4 May, I wrote:
> Some problems [...of /etc/hotplug/ieee1394/sbp2...] are, of
> course, avoided by Erik Andersen's scsi hotplug patch:
> http://sourceforge.net/mailarchive/message.php?msg_id=4451817
> (I have not yet tested the patch myself.)

For the record: I have briefly tested this patch now. It works
indeed much better than an automated add/remove-single-device
script. Contrary to the hotplug script, calls directly from sbp2
to the patched scsi_mod did not yet crash here.

This is not surprising if, as it has been suggested, the current
add/remove-single-device interface is not safeguarded against
several possible race conditions, which are apparently avoided if
the calls come from sbp2 instead of a '3rd party'.

My tests involved 3 SBP-2 devices on a single-processor, single-
1394-bus system. Again, this simple configuration can be crashed
easily if hotplug runs rescan-scsi-bus.sh.

(However, the correct solution is perhaps to install Linux 2.6...)
-- 
Stefan Richter
-=====-=--== -=-= =-=-=
http://arcgraph.de/sr/




