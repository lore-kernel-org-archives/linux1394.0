Message-ID: <4E005B0D.3080703@ladisch.de>
Date: Tue, 21 Jun 2011 10:49:17 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: Read phy registers in tasklet
References: <4DFF9E85.1070201@gatzka.org> <20110621100637.7e8b0017@stein>
In-Reply-To: <20110621100637.7e8b0017@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> On Jun 20 Stephan Gatzka wrote:
> > To work around this problem I have to read the phy registers and 
> > construct the missing selfid packet myself. This is more or less done 
> > but I wonder how I should read the phy registers when I'm inside 
> > bus_reset_tasklet(). Clearly I can't call read_phy_reg(), because this 
> > function might sleep.

In most cases, it doesn't actually sleep.  You might add a parameter to
tell it not to sleep even if the read takes longer.

>   - Is there any chance to read as much information as possible from the
>     local PHY beforehand (in the pci_probe process context), and
>     synthesize the dynamic portion of the self ID later in
>     bus_reset_tasklet?  I.e. avoid having to read PHY registers after a
>     self-ID-complete event altogether?

The connection (parent/child) information would be quite important ...


BTW:  What is the ID of this PHY, as seen by lsfirewirephy (from
<http://jujuutils.googlecode.com/files/jujuutils-0.1.tar.gz>)?


Regards,
Clemens



