Message-Id: <55A05357-9EE5-46A0-8E29-208A718C3144@mhlabs.com>
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <4A7F557D.5010105@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v935.3)
Subject: Re: SPB2 Issue (cont.) was :Re: New Stack or Old Stack on PPC
Date: Sun, 9 Aug 2009 21:45:54 -0400
References: <5E83C7A2-A17E-4B03-A794-89210C2FC652@mhlabs.com>
	<20090805125345.GZ10404@ltw.loris.tv>
	<4A79C87F.5060303@s5r6.in-berlin.de>
	<708B1845-B945-43E1-A6EF-A20373AA8B71@mhlabs.com>
	<C9125482-50F8-48A6-962A-25D49F64AC04@mhlabs.com>
	<4A7F3078.6060900@s5r6.in-berlin.de>
	<494F15B0-9334-4F30-9B41-891D92570649@mhlabs.com>
	<F6FC9B99-9EB0-46A0-902B-64D211B9626A@mhlabs.com>
	<4A7F557D.5010105@s5r6.in-berlin.de>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


On Aug 9, 2009, at 7:02 PM, Stefan Richter wrote:

> B.J. Buchalter wrote:
>> It seems to me that the AR logic is either getting confused or  
>> missing an interrupt.
>> Any suggestions as to where to look further?
>
> Do you have a chance to test the very same disk with the new stack  
> on x86?  If the TSB82AA2 is on a card, could you even put that one  
> into an x86 box for the test?

I don't have any x86 boxes set up with linux; I would need to get that  
configured -- it may take a while.

The same disk works fine on the old stack and on a Mac.

I can try the new stack on a different PPC box (G4 Mac Mini) -- that  
is set up already; so I can try that tomorrow.

The problem is definitely that the AR context is getting screwed up.

If I

$ modprobe firewire_ohci debug=5

and then

$ modprobe firewire_sbp2

[   77.859015] scsi4 : SBP-2 IEEE-1394
[   77.862781] firewire_sbp2: Workarounds for fw1.0: 0x2  
(firmware_revision 0x000223, model_id 0x000000)
[   78.074172] firewire_ohci: IRQ 00000001 AT_req
[   78.078656] firewire_ohci: IRQ 00000010 AR_req
[   78.083129] firewire_ohci: AT spd 2 tl 1b, ffc2 -> ffc1,  
ack_complete, BW req, fffff0010020 8,0
[   78.091862] firewire_ohci: AR spd 0 tl 18, ffc1 -> ffc2,  
ack_complete, BW req, 000100000000 8,0
[   78.115187] firewire_sbp2: fw1.0: logged in to LUN 0000 (0 retries)
[   78.121556] firewire_ohci: IRQ 00000001 AT_req
[   78.126034] firewire_ohci: AT spd 2 tl 1c, ffc2 -> ffc1,  
ack_complete, QW req, fffff0000210 = 000c800f
[   78.135400] firewire_ohci: IRQ 00000001 AT_req
[   78.139880] firewire_ohci: AT spd 2 tl 1d, ffc2 -> ffc1,  
ack_complete, QW req, fffff0010004 = 00000000
[   78.149371] firewire_ohci: IRQ 00000001 AT_req
[   78.153868] firewire_ohci: IRQ 00000010 AR_req
[   78.158345] firewire_ohci: AT spd 2 tl 1e, ffc2 -> ffc1,  
ack_complete, BW req, fffff0010008 8,0
[   78.167078] firewire_ohci: AR spd 2 tl 18, ffc1 -> ffc2,  
ack_complete, BW req, 000100000000 8,0
[   78.190492] scsi 4:0:0:0: Direct-Access-RBC WD       1600JB  
External  2.23 PQ: 0 ANSI: 4
[   78.199127] firewire_ohci: IRQ 00000001 AT_req
[   78.203628] firewire_ohci: IRQ 00000010 AR_req
[   78.208106] firewire_ohci: AT spd 2 tl 1f, ffc2 -> ffc1,  
ack_complete, BW req, fffff0010008 8,0
[   78.216840] firewire_ohci: AR spd 2 tl 18, ffc1 -> ffc2,  
ack_complete, BW req, 000100000000 8,0
[...]
[   78.454327] sd 4:0:0:0: [sdb] Write cache: enabled, read cache:  
enabled, doesn't support DPO or FUA
[...]
[   78.669438]  sdb:
[   78.671407] firewire_ohci: IRQ 00000001 AT_req
[   78.676087] firewire_ohci: AT spd 2 tl 29, ffc2 -> ffc1,  
ack_complete, BW req, fffff0010008 8,0
 >>>> Goes Bad Here <<<<
[   83.025654] firewire_ohci: IRQ 00000010 AR_req
[   83.030139] firewire_ohci: AR spd 0 tl 18, ffc1 -> ffc2,  
evt_no_status, BW req, 000100080000 7c28,ae0f
[  127.925235] firewire_ohci: IRQ 00200000 cycle64Seconds
[  138.846083] firewire_sbp2: fw1.0: sbp2_scsi_abort
[  138.850848] firewire_ohci: IRQ 00000001 AT_req
[  138.855328] firewire_ohci: AT spd 2 tl 2a, ffc2 -> ffc1,  
ack_complete, QW req, fffff0010004 = 00000000
[  138.864721] firewire_ohci: IRQ 00000001 AT_req
[  138.869201] firewire_ohci: IRQ 00000010 AR_req
[  138.873733] firewire_ohci: AT spd 2 tl 2b, ffc2 -> ffc1,  
ack_complete, BW req, fffff0010008 8,0
[  138.882466] firewire_ohci: AR spd 6 tl 00, 8451 -> 0000, - 
reserved-, QW req, 631e00000000 = 1061c2ff
[  138.891625] firewire_ohci: AR spd 2 tl 00, 0008 -> 0000,  
ack_complete, QW req, 000000000041 = 0faf407c
[  148.862059] firewire_sbp2: fw1.0: sbp2_scsi_abort


So you see that it is all going along fine, until 78.671407; then the  
behavior changes:

Rather than getting the AT_req and AR_req in one interrupt, we get the  
AT_req and then another interrupt for the AR_req, and that packet is  
wacky - it has a spd of 0 instead of 2, the address is odd, and it has  
no_status.

Something got scrambled in the AR queue.

I watched this go by on the bus analyzer and the BW was fine on the bus.

Again, same HW with the old stack seems to be reliable.

Best regards,

B.J. Buchalter
	





