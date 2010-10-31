Date: Sun, 31 Oct 2010 11:41:17 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: net: rate-limit log spam at transmit failure
In-Reply-To: <tkrat.01ca17fba0508ae0@s5r6.in-berlin.de>
Message-ID: <tkrat.1b9925fa1d199c23@s5r6.in-berlin.de>
References: <tkrat.01ca17fba0508ae0@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 31 Oct, Stefan Richter wrote:
> Log messages such as "firewire_net: fwnet_write_complete: failed: 10"
> (or "...failed: 11", "...12") only every 20 seconds rather than many
> times per second in bad cases.
> 
> To do: Improve firewire-net's transmit scheme to reduce or avoid these
> failures in the first place.

BTW, I tried with four instead of two pages as firewire-ohci's AR buffer
but it did not improve the situation.  Tested with default MTU of 1500
bytes.  With FW800 connections with 4kB sized packets --- e.g. in the
forensics use case or in case of fw-net with increased MTU --- we
actually might want a larger AR buffer.
-- 
Stefan Richter
-=====-==-=- =-=- =====
http://arcgraph.de/sr/




