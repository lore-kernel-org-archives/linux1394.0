Date: Tue, 21 Jun 2011 22:50:31 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Read phy registers in tasklet
Message-ID: <20110621225031.2533b3d9@stein>
In-Reply-To: <4E00E271.1030109@gatzka.org>
References: <4DFF9E85.1070201@gatzka.org> <20110621100637.7e8b0017@stein>
	<4E005B0D.3080703@ladisch.de> <4E00E271.1030109@gatzka.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan@gatzka.org
Cc: linux1394-devel@lists.sourceforge.net

On Jun 21 Stephan Gatzka wrote:
> Am 21.06.2011 10:49, schrieb Clemens Ladisch:
> > In most cases, it doesn't actually sleep.
> That's true and the main reason that I can go on.
> 
> > You might add a parameter to
> > tell it not to sleep even if the read takes longer.
> Yeah, but this seems a bit sloppy to me. What shall I do in the unlikely 
> case that I can't read the phy registers inside the tasklet? Code like
> 
> if (in_interrupt) {
>    udelay(1000);
> } else {
>    msleep(1);
> }
> 
> is not something I really head for. But if all of you feel it's o.k...

	if (condition)
		mdelay(1);
	else
		msleep(1);

is OK in principle.  But the condition in_interrupt is incorrect
  - factually since your routine is executed in tasklet context, not
    interrupt context,
  - stylistically since the calling context knows whether the routine may
    sleep or not any can pass this condition into the routine as a
    function parameter.

However, since there is the mutex problem that I mentioned earlier,
maybe you are going to end up with a separate function anyway.  In the
latter case, it is certainly advisable to make the mdelay finer grained,
similar to http://marc.info/?l=linux1394-devel&m=130788190018690 "[PATCH]
firewire: ohci: reduce potential context_stop latency".

On the other hand, conversion from tasklet to workqueue should still be
considered.

> >>    - Is there any chance to read as much information as possible from the
> >>      local PHY beforehand (in the pci_probe process context), and
> >>      synthesize the dynamic portion of the self ID later in
> >>      bus_reset_tasklet?  I.e. avoid having to read PHY registers after a
> >>      self-ID-complete event altogether?
> >
> > The connection (parent/child) information would be quite important ...
> 
> Yes, that's right, see my previous mail.

Connection state can in theory be figured out from the other self IDs.  In
practice this will be too hard.

Link state is known, our local link is active.

Gap count on the other hand cannot be determined before the self ID
complete event.  If the local node is bus manager, it needs to compare gap
counts of all PHYs in each bus generation.

> > BTW:  What is the ID of this PHY, as seen by lsfirewirephy (from
> > <http://jujuutils.googlecode.com/files/jujuutils-0.1.tar.gz>)?
> 
> I can't run this tool because my machine runs into death if I load 
> firewire-ohci.ko when I have a card with this new phy installed. But if 
> I read it directly from the phy inside bus_reset_tasklet I get for the PID:
> 0x83_30_05. The datasheet for the TSB82AA2B says it should be 
> 0x83_30_03.

Let's see.

	literature	device		product ID
	--------------------------------------------
	SGLS253B	TSB41BA3A-EP	0x833003
	SGLS362		TSB41BA3B-EP	0x833003
	SLLS678		TSB41BA3B	0x833003
	SLLS959A	TSB41BA3D	0x833003

Maybe 0x833005 is the ID of the D version but they forgot to update the
data manual.  Or it is the ID of the DI variant.  Perhaps ask at the forum
at http://e2e.ti.com/.

> The typical TI cr**.

On the other hand they publish many of their data manuals and errata
openly, unlike many other companies.
-- 
Stefan Richter
-=====-==-== -==- =-=-=
http://arcgraph.de/sr/



