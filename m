From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: SCSI Hotplug Patch?
Message-ID: <NDBBLGIKBJENLAMOLFHGIEBPCLAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030709154005.GO5830@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  9 10:26:10 2003
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>, Linux-1394-Users <linux1394-user@lists.sourceforge.net>

> > patch: **** malformed patch at line 7: }
>
> I'd bet your email program broke this.

I'll investigate. Thanks. Line 7 is the second '}'

Index: drivers/scsi/scsi.c
===================================================================
--- drivers/scsi/scsi.c	(revision 3226)
+++ drivers/scsi/scsi.c	(working copy)
@@ -1553,6 +1553,96 @@
     }
 }

>
>
> Use 2.4.22-pre3, or get the branches/linux-2.4 and put it into 2.4.21.

Do you know that this is a foreign language to me?

OK, I've downloaded something that looks like a patch from kernel.org. I
tried applying it with the same sort of command:

patch -p0 <../patch-2.4.22-pre

but it's complaining and asking my about a wrong -p or --strip option.

I know you folks that do this for a living have this committed to memory,
but I don't, and I'm not sure where to get answers like this. Sorry.

Thanks,
Mark





