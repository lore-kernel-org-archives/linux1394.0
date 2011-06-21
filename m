Date: Tue, 21 Jun 2011 10:06:37 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Read phy registers in tasklet
Message-ID: <20110621100637.7e8b0017@stein>
In-Reply-To: <4DFF9E85.1070201@gatzka.org>
References: <4DFF9E85.1070201@gatzka.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan@gatzka.org
Cc: linux1394-devel@lists.sourceforge.net

On Jun 20 Stephan Gatzka wrote:
> I'm currently implementing support for the Texas Instruments phy 
> TSB41BA3D into the Juju firewire driver. Unfortunately, this phy has a 
> bug at least in combination with the TI LLC TSB82AA2B. The selfid coming 
> from the locally connected phy is not propagated into the selfid buffer 
> of the OHCI (see http://www.ti.com/litv/pdf/sllz059 for details).

Interesting problem.  Are self-ID-complete interrupt events generated
nevertheless?

> To work around this problem I have to read the phy registers and 
> construct the missing selfid packet myself. This is more or less done 
> but I wonder how I should read the phy registers when I'm inside 
> bus_reset_tasklet(). Clearly I can't call read_phy_reg(), because this 
> function might sleep. So what is the proposed way to do this without 
> duplicating lots of code?

Two rough ideas:

  - Is there any chance to read as much information as possible from the
    local PHY beforehand (in the pci_probe process context), and
    synthesize the dynamic portion of the self ID later in
    bus_reset_tasklet?  I.e. avoid having to read PHY registers after a
    self-ID-complete event altogether?

  - bus_reset_tasklet could be converted to a workqueue item.  Then it
    could sleep.  Downside:  Has an impact on the entire stack due to the
    changed scheduling characteristics.  Upside:  The entire core topology
    code is going to be executed in non-atomic context, making it easier
    to debug, could be converted from GFP_ATOMIC to GFP_KERNEL (or for
    sbp2, GFP_NOIO) slab allocations for more robustness against low 
    memory situations...

In case of a bus_reset_tasklet -> bus_reset_work conversion, the race
condition between handler and new self-ID-complete events becomes more
likely, but I guess the already existing code that takes care of these
races is still going to be valid.
-- 
Stefan Richter
-=====-==-== -==- =-=-=
http://arcgraph.de/sr/



