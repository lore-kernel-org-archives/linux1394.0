Subject: RE: Still EXPERIMENTAL?
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <LCEIIHMNDMMNBIKJGOEKEEPFDDAA.mattp@lsil.com>
References: <LCEIIHMNDMMNBIKJGOEKEEPFDDAA.mattp@lsil.com>
Message-Id: <1035245072.12676.68.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 17:06:12 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matt Pujol <mattp@lsil.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Mon, 2002-10-21 at 16:02, Matt Pujol wrote:
> And to answer the "well if you care so much about it, then fix it"
> response...I've spent my spare time in the last couple of weeks browsing the
> code to see if there's a nifty place to add some patching.  From my reading,
> there's really not a central location to register bus resets and handle
> post-bus rest IRM/cyclemaster functions.  That kind of bothers me.  I
> refrain from making references to pasta, but the bus reset handling is
> rather circuitous.

>From what I've been able to determine, the linux 1394 stack actually
already supports most of what it takes to be an IRM (I believe that it's
mostly CSR the presence of registers).  The GASP patch that I posted a
couplet months ago pretty much brings the linux 1394 stack to being a
full IRM capable node.  Unfortunately, that patch which currently exists
as a branch under SVN is grossly out of date and breaks big-endian
machines.  I hope to get back to it in November.

Another thing that I noticed a couple months ago relating to IRM (which
may be fixed by now) is that the ISO protocol drivers did not have code
to allocate any resources from the IRM.  (I suspect that the reason
everything worked fine was that the Linux node was the root node or was
forced to be the root node with the force_root option in ohci1394.) 
Since, I have not looked at any of the current code, I do not know if
this is still the case.

One bit of functionality that the linux 1394 stack is missing (or at
least was missing) is full bus master support.  I think this would be
easiest to implement as part of the nodemgr kernel thread since most of
the bus manager duties are post bus reset if I remember correctly.

I'm not sure that complete bus master functionality is critical
initially, but IMHO, fully functional IRM support and all ISO protocol
drivers properly allocating resources from the IRM is critical.  I think
that once IRM support is properly in place, then the core stack can move
to more of a BETA state (or at least ALPHA) and individual drivers that
are still experimental keep the EXPERIMENTAL tag (i.e. eth1394).  But
that's just my opinion.

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




