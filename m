From: Ben Collins <bcollins@debian.org>
Subject: Re: SB Audigy mp3 OK under 2.6
Message-ID: <20040310230814.GO16853@phunnypharm.org>
References: <404F9B4B.7090803@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <404F9B4B.7090803@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 10 15:43:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, Mar 10, 2004 at 02:48:43PM -0800, Mark Knecht wrote:
> Ben,
>    I don't know if it actually works, but at least the problem where 
> the SB is generating interrupts and throwing messages all the time seems 
> to be gone under 2.6.3.
> 
>   I'm a little confused by the following snippet from dmesg and lspci:
> 
> 
> ohci1394: $Rev: 1097 $ Ben Collins <bcollins@debian.org>
> ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[11] 
> MMIO=[d6800000-d68007ff]  Max Packet=[2048]
> ohci1394: fw-host1: OHCI-1394 1.0 (PCI): IRQ=[10] 
> MMIO=[d5800000-d58007ff]  Max Packet=[2048]
> raw1394: /dev/raw1394 device initialized
> ieee1394: Host added: ID:BUS[1-00:1023]  GUID[080050c500014229]

> Is it true that the TI 12LV23 is OHCI 1.0, but the Audigy is 1.1?
> 
> Also, should there not be a GUID for bus 0? Or is it the same as the one 
> for bus 1 and we only show it one time?

I suspect it is true. That's not far fetched. Not sure why the GUID got
cut off on the first line. There's nothing to stop it from printing (it
should always).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



