From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: Still EXPERIMENTAL?
Message-Id: <LCEIIHMNDMMNBIKJGOEKMEPKDDAA.mattp@lsil.com>
MIME-Version: 1.0
In-Reply-To: <1035259822.21042.48.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 22:28:05 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>, Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

The driver doesn't report on the 1394 bus that it's IRM capable either.

/***********************
Matt Pujol
CoreWare Product Marketing 
USB and 1394 CoreWare Technologies
Consumer Custom Solutions Division

LSI Logic
2001 Danfield Court
Fort Collins, Co 80525
970-206-5816
970-206-5116 fax
matt.pujol@lsil.com
***********************/

-----Original Message-----
From: Dan Dennedy [mailto:dan@dennedy.org]
Sent: Monday, October 21, 2002 10:10 PM
To: Steve Kinneberg
Cc: Matt Pujol; Linux1394dev
Subject: RE: Still EXPERIMENTAL?


On Mon, 2002-10-21 at 20:04, Steve Kinneberg wrote:
> 
> >From what I've been able to determine, the linux 1394 stack actually
> already supports most of what it takes to be an IRM (I believe that it's

yes, there was discussion regarding this a couple of months ago, and
someone (Kristian, I believe) toggled the IRM capable bit for our
configROM.

> mostly CSR the presence of registers).  The GASP patch that I posted a
> couplet months ago pretty much brings the linux 1394 stack to being a
> full IRM capable node.  Unfortunately, that patch which currently exists
> as a branch under SVN is grossly out of date and breaks big-endian
> machines.  I hope to get back to it in November.

To save me from research.. is GASP required to be IRM? Or, is there
something else you added? 
 
> Another thing that I noticed a couple months ago relating to IRM (which
> may be fixed by now) is that the ISO protocol drivers did not have code
> to allocate any resources from the IRM.  (I suspect that the reason
> everything worked fine was that the Linux node was the root node or was
> forced to be the root node with the force_root option in ohci1394.) 
> Since, I have not looked at any of the current code, I do not know if
> this is still the case.

There is something in video1394 and dv1394 for internal ohci1394 channel
usage. However, we do not yet allocate channel and bandwidth from IRM. I
am working on dv1394 to fixup new reception issues. I will attempt to
add this.
 
> One bit of functionality that the linux 1394 stack is missing (or at
> least was missing) is full bus master support.  I think this would be
> easiest to implement as part of the nodemgr kernel thread since most of
> the bus manager duties are post bus reset if I remember correctly.

What is interesting is that our configROM reports that we are not busmgr
capable, yet /proc/bus/ieee1394/devices reports that my Linux OHCI node
is currently busmgr.






