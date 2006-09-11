Message-ID: <450582B4.9090201@s5r6.in-berlin.de>
Date: Mon, 11 Sep 2006 17:37:24 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2 driver error handling
References: <BAY120-DAV153D0B43585F95BCD29A74B02A0@phx.gbl>
In-Reply-To: <BAY120-DAV153D0B43585F95BCD29A74B02A0@phx.gbl>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: will <nodenet@hotmail.com>
Cc: linux1394-devel@lists.sourceforge.net

will wrote:
[...]
> unsurprisingly when a read error or something occours the scsi layer marks
> the device offline.

How do the kernel messages look like? Not all errors may be actual read
errors; some may be caused by bugs or flaws in sbp2. (I am extremely
slowly working on it. My plan is to move all IEEE 1394 transactions out
of atomic context, and to fix handling of linked ORB lists.)

[...]
> Ideally I'd like to ensure the following.
> 
> 1.	Read errors from the drive are fed back in the most complete and
> accurate fashion

This happens at the SCSI level. Sbp2 is not involved. (As far as _real_
read errors i.e. medium errors are concerned.)

Some _transport_ errors (i.e. failures in IEEE 1394 transactions) were
not checked in sbp2 and passed on to the SCSI layer if the target put
that in the first quadlet of the status block but not into the command
set part of the status block. This has been corrected in the newest code
(in -mm or at http://me.in-berlin.de/~s5r6/linux1394/updates/, will
hopefully be merged into 2.6.19-rc). There are also some small steps in
there to fix those sbp2 bugs.

> 2.	Timeout values are set to accommodate slow reads due to scratched
> CDs etc in the best possible way

This is a responsibility of the CD-ROM driver, i.e. SCSI high-level, or
of the userspace program if you use SG IO.

> 3.	Device, Host and Bus reset functions are implemented as fully as
> possible

The SBP-2 initiator (i.e. the sbp2 driver) does never reset the IEEE
1394 bus. ftp://ftp.t10.org/t10/drafts/sbp2/sbp2r04.pdf
It only resets the target fetch agent. The newest sbp2 code has a little
patch which makes the fetch agent reset more robust if called in the
context of the SCSI layer's error handler.

If you read the code, keep in mind that "SCSI Host" is a kernel-internal
concept which has no counterpart in reality for transports like SBP-2.
(It has relevance for some transports like SPI = parallel SCSI.) The
sbp2 driver deals with a "logical unit" which most closely translates to
Linux' "struct scsi_device".

> If you could provide any pointers on the above
[...]
> I thought I may possibly be able to lift at least some of the code I
> need from another suitable driver
[...]

At t10.org: MMC for CD/DVD-ROM/RW commands, SMC for changer commands.
Cdparanoia is a library known for very thorough audio extraction.

linux-scsi@vger.kernel.org is where you can get in touch with Linux'
SCSI experts, e.g. if you need help WRT the SCSI core's device state
model (offlining etc.).
-- 
Stefan Richter
-=====-=-==- =--= -=-==
http://arcgraph.de/sr/



