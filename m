From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: SCSI Hotplug Patch?
Message-ID: <NDBBLGIKBJENLAMOLFHGMECDCLAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030709161126.GP5830@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  9 11:50:10 2003
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>, Linux-1394-Users <linux1394-user@lists.sourceforge.net>

> > > Use 2.4.22-pre3, or get the branches/linux-2.4 and put it into 2.4.21.
> >
> > Do you know that this is a foreign language to me?
>
> I'm not sure what part is foreign to you. 2.4.22-pre3 is the latest -pre
> of the upcoming 2.4.22 release. This is all FAQ stuff from the kernel
> source information. If you are building your own kernels, you should
> atleast know about doing that before messing around with
> drivers/ieee1394 changes.
>
> Also, this is pretty much right off our own website.

It was just an off-hand remark. Sorry for tweaking you. It was not my
intention.

>
> > OK, I've downloaded something that looks like a patch from kernel.org. I
> > tried applying it with the same sort of command:
> >
> > patch -p0 <../patch-2.4.22-pre
>
> -p1

Ok, so I've installed 2.4.21 and then patched it using -p1. The kernel patch
applied cleanly.

I then tried the scsi_add_rem.diff patch with -p1 but it's still
complaining:

[root@jack2 linux]# pwd
/usr/src/linux
[root@jack2 linux]# patch -p1 <../scsi_add_rem.diff
can't find file to patch at input line 5
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|Index: drivers/scsi/scsi.c
|===================================================================
|--- drivers/scsi/scsi.c        (revision 3226)
|+++ drivers/scsi/scsi.c        (working copy)
--------------------------
File to patch:

>From what I can see, when I look at the file drivers/scsi/scsi.c I do not
see any text that says (revision 3226) or anything like that.

I'll go on studying and see if I can figure out what's wrong.

> >
> > I know you folks that do this for a living have this committed
> to memory,
> > but I don't, and I'm not sure where to get answers like this. Sorry.
>
> That's fine, do ask questions, but don't act like I am doing anything
> wrong.

It was never in my mind that you were doing anything wrong. Very sorry. Not
my intention at all to suggest you were. I don't even see it as I reread
what I wrote, but if it offended you then I apologize.

- Mark





