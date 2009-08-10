Message-Id: <763657E4-1AFD-467A-972E-83F8F035482F@mhlabs.com>
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <4A7FD1A4.2030806@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v935.3)
Subject: Re: SPB2 Issue (cont.) was :Re: New Stack or Old Stack on PPC
Date: Mon, 10 Aug 2009 15:13:05 -0400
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
	<4A7FCD92.6050801@s5r6.in-berlin.de>
	<4A7FD01D.7080905@s5r6.in-berlin.de>
	<4A7FD1A4.2030806@s5r6.in-berlin.de>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


On Aug 10, 2009, at 3:52 AM, Stefan Richter wrote:

> Stefan Richter wrote:
>>> What if the controller's AR DMA takes longer to hit system memory  
>>> than the controller is let to believe by the board?
>> Please add an mdelay(10); at the beginning of the AR-req tasklet  
>> and see what happens.
>
> PS:  Or perhaps the timing difference was just coincidence.  If the  
> test with mdelay doesn't help, could you add logging to the AR-req  
> tasklet conditionally when a packet spills over from one descriptor  
> to the next? (If you aren't sure how to check for this, I could have  
> a look.)

So, the mdelay did not make a difference.

Turns out that the problem is not when the HW transitions from one  
descriptor to the next, but rather while it is still processing (the  
first) descriptor.

Here is a trace where the problem occurs. This is three successive  
packets into the async receive ar_context_tasklet. The first is the  
last "good" packet. Then next is a corrupt packet, and then the third  
looks good, but the DMA and the context processing seem to be offset  
by one quadlet, so the ar_context_tasklet is no longer able to parse  
the data.

This is really, really odd. It sort of looks like a HW problem, but it  
also does point out a potential problem in the stack that if there is  
a HW error, there is no recovery. It sort of looks like a PCI burst  
was interrupted. But I am not sure how I would "fix" this. Is this  
just indicative of broken HW?

[ 2071.192577] firewire_ohci:  
************************************************
[ 2071.199553] firewire_ohci: in ar_context_tasklet:
[ 2071.204267] firewire_ohci:   processing context cf0d8d18
[ 2071.209676] firewire_ohci:   processing buffer cfb13000
[ 2071.214998] firewire_ohci:   next buffer cf15d000
[ 2071.219798] firewire_ohci:   buffer data base addr cfb13014
[ 2071.225468] firewire_ohci:   d->req_count 4076
[ 2071.230008] firewire_ohci:   d->res_count 2672
[ 2071.234547] firewire_ohci:   d->transfer_status 33873
[ 2071.239695] firewire_ohci:   d->control 280c
[ 2071.244061] firewire_ohci:   d->data_address 0fb13014
[ 2071.249210] firewire_ohci:   d->branch_address 0f15d001
[ 2071.256017] firewire_ohci:   buffer start cfb13574
[ 2071.262388] firewire_ohci:   buffer end cfb13590
[ 2071.268586] firewire_ohci:    cfb13574: 1061c2ff
[ 2071.273213] firewire_ohci:    cfb13578: 0100c1ff
[ 2071.277840] firewire_ohci:    cfb1357c: 00000000
[ 2071.282467] firewire_ohci:    cfb13580: 00000800
[ 2071.287094] firewire_ohci:    cfb13584: 41000000
[ 2071.291726] firewire_ohci:    cfb13588: 0faa207c
[ 2071.296353] firewire_ohci:    cfb1358c: 6a365184
[ 2071.300988] firewire_ohci: AR spd 2 tl 18, ffc1 -> ffc2,  
ack_complete, BW req, 000100000000 8,0
[ 2071.309710] firewire_sbp2: Recieved SPB-2 status write len=8  
payload=cfaf6678
[ 2071.316860] firewire_sbp2: 0: 41000000
[ 2071.320616] firewire_sbp2: 1: faa207c
[ 2071.324481]  sdb:
[ 2071.326429] firewire_ohci: IRQ 00000001 AT_req
[ 2071.331114] firewire_ohci: AT spd 2 tl 0a, ffc2 -> ffc1,  
ack_complete, BW req, fffff0010008 8,0
[ 2075.802048] firewire_ohci: IRQ 00000010 AR_req
[ 2075.806515] firewire_ohci:  
************************************************
[ 2075.813492] firewire_ohci: in ar_context_tasklet:
[ 2075.818205] firewire_ohci:   processing context cf0d8d18
[ 2075.823614] firewire_ohci:   processing buffer cfb13000
[ 2075.828935] firewire_ohci:   next buffer cf15d000
[ 2075.833734] firewire_ohci:   buffer data base addr cfb13014
[ 2075.839402] firewire_ohci:   d->req_count 4076
[ 2075.843940] firewire_ohci:   d->res_count 2644
[ 2075.848478] firewire_ohci:   d->transfer_status 33873
[ 2075.853624] firewire_ohci:   d->control 280c
[ 2075.857988] firewire_ohci:   d->data_address 0fb13014
[ 2075.863134] firewire_ohci:   d->branch_address 0f15d001
[ 2075.869940] firewire_ohci:   buffer start cfb13590
[ 2075.876309] firewire_ohci:   buffer end cfb135ac
[ 2075.882505] firewire_ohci:    cfb13590: 1061c2ff
[ 2075.887131] firewire_ohci:    cfb13594: 00000000	<--- Corrupt
[ 2075.891757] firewire_ohci:    cfb13598: 41000000	<--- Corrupt
[ 2075.896382] firewire_ohci:    cfb1359c: 00000000	<--- Corrupt
[ 2075.901007] firewire_ohci:    cfb135a0: 00000000	<--- Corrupt
[ 2075.905633] firewire_ohci:    cfb135a4: 00000000	<--- Corrupt
[ 2075.910258] firewire_ohci:    cfb135a8: b9ca5184
[ 2075.914894] firewire_ohci: AR spd 0 tl 18, 0000 -> ffc2,  
evt_no_status, BW req, 000000000041 0,0
[ 2075.923704] firewire_ohci: AR spd 0 tl 00, 8451 -> 0000,  
evt_no_status, QW req, cab900000000 = 00000000
[ 2085.458668] firewire_ohci: IRQ 00200000 cycle64Seconds
[ 2132.107511] firewire_sbp2: fw1.0: sbp2_scsi_abort
[ 2132.112278] firewire_ohci: IRQ 00000001 AT_req
[ 2132.116758] firewire_ohci: AT spd 2 tl 0b, ffc2 -> ffc1,  
ack_complete, QW req, fffff0010004 = 00000000
[ 2132.126151] firewire_ohci: IRQ 00000001 AT_req
[ 2132.130632] firewire_ohci: IRQ 00000010 AR_req
[ 2132.135157] firewire_ohci: AT spd 2 tl 0c, ffc2 -> ffc1,  
ack_complete, BW req, fffff0010008 8,0
[ 2132.143881] firewire_ohci:  
************************************************
[ 2132.150856] firewire_ohci: in ar_context_tasklet:
[ 2132.155569] firewire_ohci:   processing context cf0d8d18
[ 2132.160975] firewire_ohci:   processing buffer cfb13000
[ 2132.166294] firewire_ohci:   next buffer cf15d000
[ 2132.171093] firewire_ohci:   buffer data base addr cfb13014
[ 2132.176762] firewire_ohci:   d->req_count 4076
[ 2132.181300] firewire_ohci:   d->res_count 2616
[ 2132.185837] firewire_ohci:   d->transfer_status 33873
[ 2132.190984] firewire_ohci:   d->control 280c
[ 2132.195347] firewire_ohci:   d->data_address 0fb13014
[ 2132.200494] firewire_ohci:   d->branch_address 0f15d001
[ 2132.207299] firewire_ohci:   buffer start cfb135ac
[ 2132.213668] firewire_ohci:   buffer end cfb135c8
[ 2132.219865] firewire_ohci:    cfb135ac: 00000000	<--- Offset
[ 2132.224490] firewire_ohci:    cfb135b0: 1061c2ff
[ 2132.229115] firewire_ohci:    cfb135b4: 0100c1ff
[ 2132.233740] firewire_ohci:    cfb135b8: 00000000
[ 2132.238365] firewire_ohci:    cfb135bc: 00000800
[ 2132.242990] firewire_ohci:    cfb135c0: 41000000
[ 2132.247616] firewire_ohci:    cfb135c4: 0fa6007c
[ 2132.252249] firewire_ohci: AR spd 0 tl 00, ffc2 -> 0000,  
evt_data_write, QW req, 6110ffc10001 = 00000000
[ 2132.261753] firewire_ohci: AR spd 0 tl 00, 7c00 -> 0000,  
evt_no_status, QR req, a60f8451d4e2

Thanks,

B.J. Buchalter
	





