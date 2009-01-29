Message-ID: <4981FC08.1010002@s5r6.in-berlin.de>
Date: Thu, 29 Jan 2009 19:57:12 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 12573] New: ieee1394/video1394: kernel BUG at
	drivers/ieee1394/dma.c:173
References: <bug-12573-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-12573-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.  Responses will be copied into bugzilla if you add
Cc: bugme-daemon@bugzilla.kernel.org and keep the [Bug ...] in the subject.

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=12573
> 
>            Summary: ieee1394/video1394: kernel BUG at
>                     drivers/ieee1394/dma.c:173
>            Product: Drivers
>            Version: 2.5
>      KernelVersion: 2.6.25, 2.6.27, 2.6.28
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: stefan-r-bz@s5r6.in-berlin.de
> OtherBugsDependingO 10046
>              nThis:
> 
> 
> Using the video1394 driver with certain parameters crashes the kernel.
> http://marc.info/?l=linux1394-devel&t=123305327200009
> 
> Judging from the history of the involved code, it is likely that this problem
> exists in much older kernels too.
> 
> Meanwhile, firewire-core together with the respective libdc1394 backend has
> become available as an actively maintained alternative to video1394.  Hence I'm
> linking this to bug 10046 but am not closing it right away due to the severity
> of the issue.
> 
> 


-- 
Stefan Richter
-=====-==--= ---= ===-=
http://arcgraph.de/sr/



