From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: just found the async write bug
Message-ID: <000b01c27edf$2e1aa4a0$b50aa8c0@mknecht>
MIME-Version: 1.0
In-Reply-To: <005801c27edb$e661ec70$2b416b82@ai.sri.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 16:13:02 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'linux1394-devel' <linux1394-devel@lists.sourceforge.net>

Kurt wrote "months"

Mark thought "years"

;-)

Answer on testing - "No, because no one gets paid and no one wants to do
it." This is a really big problem all though Linux development circles. It's
a really big problem...

-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Kurt
Konolige
Sent: Monday, October 28, 2002 3:44 PM
To: Dan Dennedy; linux1394-devel
Subject: RE: just found the async write bug


Dan, thanks for finding this.  I don't know why my version worked, but it
did; anyhow it's great to have it straightened out.

This brings up a disturbing point, though -- if something as basic as async
write of a quadlet could be broken, and not be noticed for several months,
is there an adequate testing protocol in place for major changes like this?

Cheers --Kurt

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Dan
> Dennedy
> Sent: Monday, October 28, 2002 2:57 PM
> To: linux1394-devel
> Subject: just found the async write bug
>
>
> The bug afflicted quadlet writes. All data, regardless of size, was
> being put into the data field of the packet. However, in the case of
> quadlet, it must be put into the last quadlet of the header. I fixed it
> in subversion.
>
> I do not know how Kurt Konolige was able to make it work depending upon
> version of libraw1394. It was simply broken. Perhaps he was just mislead
> and not as knee deep in the various versions I am working with. I
> successfully tested my change against libraw1394-0.9 and current svn
> version of libraw1394 (merged weihs branch).
>
> +-DRD-+
>
>
>
>
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel



-------------------------------------------------------
This sf.net email is sponsored by:ThinkGeek
Welcome to geek heaven.
http://thinkgeek.com/sf
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel





