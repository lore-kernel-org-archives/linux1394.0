Date: Tue, 21 Jun 2011 15:14:20 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Read phy registers in tasklet
Message-ID: <20110621151420.415bed5b@stein>
In-Reply-To: <4E005B0D.3080703@ladisch.de>
References: <4DFF9E85.1070201@gatzka.org> <20110621100637.7e8b0017@stein>
	<4E005B0D.3080703@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Jun 21 Clemens Ladisch wrote:
> Stefan Richter wrote:
> > On Jun 20 Stephan Gatzka wrote:
> > > To work around this problem I have to read the phy registers and 
> > > construct the missing selfid packet myself. This is more or less done 
> > > but I wonder how I should read the phy registers when I'm inside 
> > > bus_reset_tasklet(). Clearly I can't call read_phy_reg(), because this 
> > > function might sleep.
> 
> In most cases, it doesn't actually sleep.  You might add a parameter to
> tell it not to sleep even if the read takes longer.

There is a problem with serialization though.  Everytime when read_phy_reg
is called in a potentially concurrent context, it is currently serialized
by ohci->phy_reg_mutex.  A variant of (ohci_)read_phy_reg which does not
sleep would have to employ mutex_trylock() and would fail in the unlikely
event that anybody else is holding the mutex.  Or we would have to
sacrifice the ability to sleep while reading PHY registers altogether.

> >   - Is there any chance to read as much information as possible from the
> >     local PHY beforehand (in the pci_probe process context), and
> >     synthesize the dynamic portion of the self ID later in
> >     bus_reset_tasklet?  I.e. avoid having to read PHY registers after a
> >     self-ID-complete event altogether?
> 
> The connection (parent/child) information would be quite important ...

It could be derived based on the 0..n other received self IDs, but
admittedly this is difficult and somewhat dangerous.

> BTW:  What is the ID of this PHY, as seen by lsfirewirephy (from
> <http://jujuutils.googlecode.com/files/jujuutils-0.1.tar.gz>)?
> 
> Regards,
> Clemens

-- 
Stefan Richter
-=====-==-== -==- =-=-=
http://arcgraph.de/sr/



