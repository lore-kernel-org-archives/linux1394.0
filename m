Date: Mon, 10 Oct 2011 22:08:50 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Use posted writes for firewire-net.
Message-ID: <20111010220850.37835642@stein>
In-Reply-To: <4E9334C9.5040307@gatzka.org>
References: <1317066270-2310-1-git-send-email-stephan@gatzka.org>
	<20111009180539.5ba42934@stein> <4E9334C9.5040307@gatzka.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan@gatzka.org
Cc: linux1394-devel@lists.sourceforge.net

On Oct 10 Stephan Gatzka wrote:
> It's interesting that the performance only increased by these few per 
> cents on your systems.
> 
> On our embedded systems (ppc MPC5200 400 Mhz and ARM Cortex A8 with 1.5 
> GHz) we had an increase between 10% and 30% but we did all measurements 
> with iperf.

One factor is whether the response packets cause additional arbitration
gaps, or don't.  I'm not sure about that and too lazy to look it up right
now. :-)  Another aspect is whether the generation of response packets
causes significant CPU overhead.  The packet rate is in the order of
magnitude of 13 kHz ( = 20 MB/s / 1500 B/packet), but how many cycles per
packet might be spent?
-- 
Stefan Richter
-=====-==-== =-=- -=-=-
http://arcgraph.de/sr/



