From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: Race between fw_send_request and fw_flush_transactions?
Date: Sat, 8 Mar 2008 12:45:45 -0500
References: <200803080239.20048.jwilson@redhat.com>
	<47D2C1C9.3090302@s5r6.in-berlin.de>
In-Reply-To: <47D2C1C9.3090302@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200803081245.45614.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Saturday 08 March 2008 11:41:45 am Stefan Richter wrote:
> Jarod Wilson wrote:
> > Basically, I'm hitting about a 95% failure rate trying to read config
> > roms on freshly plugged in/powered up devices.
>
> I found a hardware combination here which is "giving up on config rom"
> all the time when I plug a certain bus powered device into a hub.  The
> failures happen with RCODE_CANCELLED at different seemingly random ROM
> indexes.

Seems possible this particular race accounts for most of the remaining 'giving 
up on config rom' cases that still crop up...

I occasionally get through a few ROM indexes, and even less occasionally, 
actually get through all of 'em and login to devices, but the bulk of my 
failures are on index 0.

> These failures do not happen if I plug that device directly into the PC,
> or if I unload and reload firewire-ohci.

I've primarily been paying attention with devices plugged directly into my 
laptop, and I want to say the situation was marginally better if a hub was 
introduced, but I'll have to double-check that.

-- 
Jarod Wilson
jwilson@redhat.com



