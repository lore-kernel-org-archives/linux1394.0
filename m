Subject: RE: Still EXPERIMENTAL?
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1035259822.21042.48.camel@kino.dennedy.org>
References: <LCEIIHMNDMMNBIKJGOEKEEPFDDAA.mattp@lsil.com> 
	<1035245072.12676.68.camel@stevek> 
	<1035259822.21042.48.camel@kino.dennedy.org>
Message-Id: <1035304945.12677.108.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 22 09:44:03 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Mon, 2002-10-21 at 21:10, Dan Dennedy wrote:
> On Mon, 2002-10-21 at 20:04, Steve Kinneberg wrote:
> > 
> > >From what I've been able to determine, the linux 1394 stack actually
> > already supports most of what it takes to be an IRM (I believe that it's
> 
> yes, there was discussion regarding this a couple of months ago, and
> someone (Kristian, I believe) toggled the IRM capable bit for our
> configROM.

I seem to recall the same thing and I thought that a change went in that
enabled the IRM contender bit.  Maybe my memory is just faulty.

> 
> > mostly CSR the presence of registers).  The GASP patch that I posted a
> > couplet months ago pretty much brings the linux 1394 stack to being a
> > full IRM capable node.  Unfortunately, that patch which currently exists
> > as a branch under SVN is grossly out of date and breaks big-endian
> > machines.  I hope to get back to it in November.
> 
> To save me from research.. is GASP required to be IRM? Or, is there
> something else you added? 

Proper usage of GASP requires a 1394-2000 (formerly 1394a) compliant
IRM.  1394-2000 adds a couple registers to the CSR which describe which
ISO channel GASP uses.  (That may not be a precisely correct summary of
the spec. but its close enough for now.)


>  
> > One bit of functionality that the linux 1394 stack is missing (or at
> > least was missing) is full bus master support.  I think this would be
> > easiest to implement as part of the nodemgr kernel thread since most of
> > the bus manager duties are post bus reset if I remember correctly.
> 
> What is interesting is that our configROM reports that we are not busmgr
> capable, yet /proc/bus/ieee1394/devices reports that my Linux OHCI node
> is currently busmgr.

I don't know if things have changed yet or not, but I remember somewhere
in the code that if the Linux box is the root node that it would set a
flag indicating that it was the bus manager rather than using the 1394
specified algorithm for determining the bus master (much less do any bus
master duties).  I suspect /proc/bus/ieee1394/devices is just reporting
the status of that flag.


-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




