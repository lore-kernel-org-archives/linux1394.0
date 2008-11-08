Date: Sat, 8 Nov 2008 13:10:27 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: detect and log TSB81BA3 erratum
In-Reply-To: <tkrat.f09c80ed76dd6c79@s5r6.in-berlin.de>
Message-ID: <tkrat.c1f1f4c5bdce6660@s5r6.in-berlin.de>
References: <tkrat.f09c80ed76dd6c79@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> While testing a larger 1394b bus, I saw the following Texas Instruments
> TSB81BA3 hardware bug at work:  On a 1394b-only bus with three or more
> PHYs and differing cable lengths or differing hop speeds, the PHYs
> repeatedly cause bus resets during traffic on the bus, as documented in
> TI's "TSB81BA3 Errata (Rev. C)" SLLZ015C.  These resets cause massive
> I/O failures.
...
> +	if (reset_initiators != 1) {
> +		fw_error("%d bus reset initiators, hardware bug?\n",
> +			 reset_initiators);
> +		if (beta_repeaters_present)
> +			fw_error("try cables with matched length "
> +				 "or add a 1394a node\n");
> +	}

I have a 1394b 8-port hub here which consists of six cascaded TSB81BA3.
With such a hub, matched cable lengths don't help because there are
short hops within the hub.  Suppressing BOSS arbitration by plugging in
a 1394a PHY is the only option to make such a bus work.

Alas, firewire-core cannot yet optimize the gap count in the presence of
1394b repeaters.  Somebody should implement gap count optimization based
on propagation delay measurement to make my bus go as fast as it can...
-- 
Stefan Richter
-=====-==--- =-== -=---
http://arcgraph.de/sr/




