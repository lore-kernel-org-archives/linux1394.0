Message-ID: <BasiliX-1.1.0-1141580431440b228f4b31c@charon.bcc.bilkent.edu.tr>
From: <polat@ee.bilkent.edu.tr>
Reply-To: polat@ee.bilkent.edu.tr
Subject: Re: Setting BusID
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  5 16:49:59 2006
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

I was wrong by saying "Bus Master". I want to mean IRM.

Is there a way to make the kernel support bus IDs other 
than 0x3FF? (By changing somewhere in the kernel)




On 05 Mar 2006 19:15 EET you wrote:

> polat@ee.bilkent.edu.tr wrote:
> > I'm trying to create a 1394 network with different buses. To do this I
> > want to use FireWire cards as bridges. And FireWire cards are going to
> > be connected to each other over a 1394 hub.
> > 
> > As far as I know I can enable the bridging option by setting the
> > register at offset 0x408 in the CSR.
> 
> Are you trying to implement an IEEE 1394.1 bridge? If yes, I can't help 
> you since I don't have access to the spec.
> 
> > You said that current kernel supports only 0x3FF as Bus ID.
> 
> I said the current kernel supports only 0x3FF as bus ID in the source ID 
> of requests. By that I meant the source_ID field of outgoing read/ 
> write/ lock request packets; however the same is true for outgoing read/ 
> write/ lock response packets.
> 
> > Is that  mean every linux machine assumes it self as the master of the
> > whole bus?
> > 
> > Im asking it because in a network as I explained above, there should
> > be a bus master per bus.
> 
> If you mean "Bus Master" as described by IEEE 1394/ IEEE 1394 A: No, 
> Linux never assumes Bus Master role. It does assume Isochronous Resource 
> Manager role if appropriate. When being IRM, it assumes that no Bus 
> Manager exists (this is a bug of the current implementation) and 
> performs a few bus management functions which an IRM may perform in 
> absence of a BM. However these IRM/BM functions are unrelated to bus 
> bridging.
> 
> Or do you mean something else by "bus master"?
> -- 
> Stefan Richter
> -=====-=-==- --== --=-=
> http://arcgraph.de/sr/




