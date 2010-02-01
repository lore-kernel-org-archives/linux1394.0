Message-ID: <4B6757F5.9020703@s5r6.in-berlin.de>
Date: Mon, 01 Feb 2010 23:38:45 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 15203] New: Disconnects on heavy load
References: <bug-15203-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-15203-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: bugzilla-daemon@bugzilla.kernel.org, linux1394-devel@lists.sourceforge.net

For the list to know.  If you want to respond on the list and on
bugzilla, add Cc: bugzilla-daemon@bugzilla.kernel.org abd keep the [Bug
...] in the subject.

bugzilla-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=15203
> 
>            Summary: Disconnects on heavy load
>            Product: Drivers
>            Version: 2.5
>     Kernel Version: 2.6.33-rc4
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: joerg@alea.gnuu.de
>         Regression: No
> 
> 
> Created an attachment (id=24843)
>  --> (http://bugzilla.kernel.org/attachment.cgi?id=24843)
> kernel log
> 
> Hi,
> 
> I've made a backup of my filesystem and copied the content to an external via
> firewire attached disk. After some data was written, the kernel lost the
> connection to the drive and the copying stopped. I had the unplug and plug in
> the device again, to access the disk. I think I can reproduce it by copying
> many data to the disk.
> 


-- 
Stefan Richter
-=====-==-=- --=- ----=
http://arcgraph.de/sr/



