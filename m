From: Pavel Machek <pavel@ucw.cz>
Subject: Re: ACPI S3 and ieee1394 don't get along
Message-ID: <20050914205432.GA3460@elf.ucw.cz>
References: <200509131156.31914.lkml@kcore.org> <43276C2D.2000901@s5r6.in-berlin.de> <200509140708.12281.lkml@kcore.org>
Mime-Version: 1.0
In-Reply-To: <200509140708.12281.lkml@kcore.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 14 13:57:06 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jan De Luyck <lkml@kcore.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Hi!

> > > after putting my laptop into S3 and reviving it at home, the firewire
> > > interface was unusable, no response when plugging in my external disk,
> > > loading sbp2 manually didn't trigger anything.
> >
> > [...]
> >
> > > I saw this thread:
> > > http://marc.theaimsgroup.com/?l=linux1394-user&m=111262313930798&w=2
> > > tho I'm not sure if it's relevant to this.
> >
> > IEEE 1394 power management (i.e. management of bus power consumption or
> > of other nodes' internal power states) is not related to ACPI suspend/
> > resume of the local controller AFAICS.
> 
> I thought so. It was the only thing even remotely relevant I found on the mailinglists tho.
> 
> > According to your log, the cause is to be looked for in ohci1394's
> > purely hardware related parts or perhaps even outside of the ieee1394
> > subsystem.
> 
> I've attached the lspci -vvx before and after suspending to S3. There are a lot of differences, 
> but I have no idea how to interprete them :/

pci_save_state/pci_restore_state missing somewhere?
									Pavel

-- 
if you have sharp zaurus hardware you don't need... you know my address



