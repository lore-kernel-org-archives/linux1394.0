Message-Id: <200308091052.h79AqTu0024338@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: about /proc/scsi/scsi
In-Reply-To: <Law9-F48MXb0zrAXBir0003e1d1@hotmail.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug  9 03:53:04 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: leonshark@hotmail.com
Cc: linux1394-devel@lists.sourceforge.net

On  9 Aug, HU Shark wrote:
> 1. if my system hadn't /proc fs,what should i do to add a 1394 disk?

See linux1394.org about the scsi-hotplug patch. I think it works
with CONFIG_PROC_FS off but haven't tried this in particular
myself.

Another option is kernel 2.6 where this functionality is moved
out of /proc too.

> 2. when i exec "echo "scsi add-single-device....." ....., what will happen 
> in scsi driver or which function of scsi driver will be call?

Grep for 'add-single-device' in the sources.
-- 
Stefan Richter
-=====-=--== =--- -=--=
http://arcgraph.de/sr/




