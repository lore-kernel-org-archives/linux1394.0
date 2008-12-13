Message-ID: <4943BB51.5050704@s5r6.in-berlin.de>
Date: Sat, 13 Dec 2008 14:40:33 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 12215] New: eth1394: use netif_carrier_{on,off} instead
	of netif_{stop,wake}_queue during bus reset phase
References: <bug-12215-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-12215-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.
I closed this as "won't fix" for now.

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=12215
> 
>            Summary: eth1394: use netif_carrier_{on,off} instead of
>                     netif_{stop,wake}_queue during bus reset phase
>            Product: Drivers
>            Version: 2.5
>      KernelVersion: all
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
> eth1394 uses the netif API in a wrong way:
> http://lkml.org/lkml/2008/7/21/332
> 
> 


-- 
Stefan Richter
-=====-==--- ==-- -==-=
http://arcgraph.de/sr/



