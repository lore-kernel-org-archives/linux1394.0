Subject: Re: Still EXPERIMENTAL?
References: <LCEIIHMNDMMNBIKJGOEKEEPFDDAA.mattp@lsil.com>
	<1035245072.12676.68.camel@stevek>
	<1035259822.21042.48.camel@kino.dennedy.org>
	<1035304945.12677.108.camel@stevek>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <1035304945.12677.108.camel@stevek>
Message-ID: <m3n0p686yk.fsf@DK300KRH.bang-olufsen.dk>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 22 15:07:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Dan Dennedy <dan@dennedy.org>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

Steve Kinneberg <kinnebergsteve@acmsystems.com> writes:

> On Mon, 2002-10-21 at 21:10, Dan Dennedy wrote:
> > On Mon, 2002-10-21 at 20:04, Steve Kinneberg wrote:
> > > 
> > > >From what I've been able to determine, the linux 1394 stack actually
> > > already supports most of what it takes to be an IRM (I believe that it's
> > 
> > yes, there was discussion regarding this a couple of months ago, and
> > someone (Kristian, I believe) toggled the IRM capable bit for our
> > configROM.
> 
> I seem to recall the same thing and I thought that a change went in that
> enabled the IRM contender bit.  Maybe my memory is just faulty.

Yes, I made that change - it was a question of setting the bit in the
bus info block and, more importantly, instructing the phy to set the C
bit (irm contender) in the self ID packets we send out.  As for
supporting the full IRM functionality, no we don't actually do that
yet.  It's mainly the CM selection code that's not in place yet, the
resource tracking registers (channels and bw) are implemented.

[...]

> > > One bit of functionality that the linux 1394 stack is missing (or at
> > > least was missing) is full bus master support.  I think this would be
> > > easiest to implement as part of the nodemgr kernel thread since most of
> > > the bus manager duties are post bus reset if I remember correctly.
> > 
> > What is interesting is that our configROM reports that we are not busmgr
> > capable, yet /proc/bus/ieee1394/devices reports that my Linux OHCI node
> > is currently busmgr.
> 
> I don't know if things have changed yet or not, but I remember somewhere
> in the code that if the Linux box is the root node that it would set a
> flag indicating that it was the bus manager rather than using the 1394
> specified algorithm for determining the bus master (much less do any bus
> master duties).  I suspect /proc/bus/ieee1394/devices is just reporting
> the status of that flag.

The current stack doesn't deal with bus management at all, except for
maintaining (erroneously) the value of is_busmgr flag.

Kristian





