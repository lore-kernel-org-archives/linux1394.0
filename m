Message-ID: <4A7FCD92.6050801@s5r6.in-berlin.de>
Date: Mon, 10 Aug 2009 09:34:42 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: SPB2 Issue (cont.) was :Re: New Stack or Old Stack on PPC
References: <5E83C7A2-A17E-4B03-A794-89210C2FC652@mhlabs.com>
	<20090805125345.GZ10404@ltw.loris.tv>
	<4A79C87F.5060303@s5r6.in-berlin.de>
	<708B1845-B945-43E1-A6EF-A20373AA8B71@mhlabs.com>
	<C9125482-50F8-48A6-962A-25D49F64AC04@mhlabs.com>
	<4A7F3078.6060900@s5r6.in-berlin.de>
	<494F15B0-9334-4F30-9B41-891D92570649@mhlabs.com>
	<F6FC9B99-9EB0-46A0-902B-64D211B9626A@mhlabs.com>
	<4A7F557D.5010105@s5r6.in-berlin.de>
	<55A05357-9EE5-46A0-8E29-208A718C3144@mhlabs.com>
In-Reply-To: <55A05357-9EE5-46A0-8E29-208A718C3144@mhlabs.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

B.J. Buchalter wrote:
> I can try the new stack on a different PPC box (G4 Mac Mini) -- that is 
> set up already; so I can try that tomorrow.

That would be a very valuable test; please try it.

[...]
> So you see that it is all going along fine, until 78.671407; then the
> behavior changes:
> 
> Rather than getting the AT_req and AR_req in one interrupt, we get the 
> AT_req and then another interrupt for the AR_req, and that packet is
> wacky

No, your log shows separate AT and AR interrupts all the time; the 
difference is that first you get the two interrupts logged, then you get 
the two tasklets logged.  At those occasions the target completes SBP-2 
transactions very quickly; quicker than the initiator schedules its 
tasklets.

Latency between AR interrupt and AR tasklet is 0.0132 seconds.

At 78.671407, the target completes the SBP-2 transaction much later 
(after 4.5 seconds).  Latency between AR interrupt and AR tasklet is now 
0.0045 seconds because the AT tasklet isn't holding up the AR tasklet.

What if the controller's AR DMA takes longer to hit system memory than 
the controller is let to believe by the board?

> Again, same HW with the old stack seems to be reliable.

Could you record the latency between AR interrupt and AR tasklet when 
ohci1394/ ieee1394/ sbp2 are at the helm?
-- 
Stefan Richter
-=====-==--= =--- -=-=-
http://arcgraph.de/sr/



