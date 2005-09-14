From: Pavel Machek <pavel@ucw.cz>
Subject: Re: ACPI S3 and ieee1394 don't get along
Message-ID: <20050914084621.GA1941@elf.ucw.cz>
References: <200509131156.31914.lkml@kcore.org> <20050913102049.GA1876@elf.ucw.cz> <43276CC3.20105@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <43276CC3.20105@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 14 01:48:01 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net, Jan De Luyck <lkml@kcore.org>

Hi!

> >Last time I checked, you could still break ohci1394 be repeatedly
> >loading it and unloading it.
> 
> Do you have details available on that?
> 
> I never saw such a bug with the two PCI OHCI controllers I can currently 
> test. I'm not running any isochronous applications though.

I asked around and it seems to be gone in recent kernels. So sorry
about the noise.
								Pavel
-- 
if you have sharp zaurus hardware you don't need... you know my address



