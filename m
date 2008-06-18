Message-ID: <485975B6.7020000@s5r6.in-berlin.de>
Date: Wed, 18 Jun 2008 22:53:10 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: [Bug 10936] New: fw-ohci: DV reception with dvgrab broken on VT630x
	in OHCI 1.0 mode
References: <bug-10936-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-10936-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.

Well, of course everybody here knows this already because it's an old 
problem.  But what surprised me today is that kino works, only dvgrab 
fails.  In case of dvgrab, the IR DMA context simply stops after very 
few frams and never goes active again.

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=10936
> 
>            Summary: fw-ohci: DV reception with dvgrab broken on VT630x in
>                     OHCI 1.0 mode
>            Product: Drivers
>            Version: 2.5
>      KernelVersion: 2.6.22 and later
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: stefan-r-bz@s5r6.in-berlin.de
> 
> 
> fw-ohci works incorrectly with VIA VT6306 and VT6307 if the controller EEPROM
> programs them into OHCI 1.0 mode (most or all VT6306, many but not all VT6307):
> 
> DV reception with dvgrab stops after a few frames (one or two frames fro
> example).  Curiously, reception with kino actually works.
> 
> Last tested:  libraw1394 from Dan Dennedy's git repo (revision
> f9681ff59da0acca543ad5d15213c6253114f0ce from April 30 plus "Plug dir leak and
> initialize data structs"), dvgrab 3.1, kino 1.3.0
> 
> See downstream report at https://bugzilla.redhat.com/show_bug.cgi?id=415841
> 
> 


-- 
Stefan Richter
-=====-==--- -==- =--=-
http://arcgraph.de/sr/



