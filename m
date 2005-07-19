From: Hakan Ardo <hakan@debian.org>
Subject: Re: 1394b Fiber Optic
Message-ID: <20050719112446.GC26516@kalle.ardoe.net>
References: <20050713142931.GK32480@kalle.ardoe.net> <42D5B8DC.4080008@s5r6.in-berlin.de> <20050714101511.GO32480@kalle.ardoe.net> <42D6CCED.1060903@s5r6.in-berlin.de> <20050715121943.GA26787@kalle.ardoe.net> <42D83EFF.7040700@s5r6.in-berlin.de> <20050718102616.GD26787@kalle.ardoe.net> <42DC3F3C.70406@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <42DC3F3C.70406@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 19 04:27:13 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi again,
I commented out line 530 of ohci1394.c:

	/* Don't accept phy packets into AR request context */
	//reg_write(ohci, OHCI1394_LinkControlClear, 0x00000400);

and now I recieve the phy responce packets! But if I read the bits right
(the selfid printout is in reverse byte order?) my host adapter has phyid 1
and the cameras has phyid 0 and port 0 on the host adapter is connected to
port 3 on the camera, and both sides of the connection reports the
negotiation_speed to be 3, eg 800 MBit/s. So I'm afraid reading the phy regs
won't solve my porblem :(

>From 1394commander:

  new generation number: 6, 2 nodes on the bus, local ID: 1
  Command: p 0x00141100
  Command: p 0x01140100

>From the log:

  ieee1394: Including SelfID 0x58c47f80
  ieee1394: Including SelfID 0xd6cc7f81
  fw-host1: Got phy packet ctx=0 0x001c1160 ... discarded
  fw-host1: Got phy packet ctx=0 0x011c0160 ... discarded 


On Tue, Jul 19, 2005 at 01:46:04AM +0200, Stefan Richter wrote:
> Hakan Ardo wrote:
> >I've now tried to send some remote access packages from
> >hpsb_selfid_complete, but I'm getting no responces, please see attached
> >patch. Is this a good place for sending those packages? Am I using the
> >package sending interface correctly?
> 
> You will see ohci1394's message about a received PHY packet only
> if you compiled with CONFIG_IEEE1394_VERBOSEDEBUG defined.
> 
> It should be possible to test sending remote access packets (and
> thus hopefully getting remote reply packets in ohci1394) from
> outside the kernel with 1394commander through raw1394:
> # echo p 0x12345678 | 1394commander
> (Insert the actual hex code of the first quadlet of the PHY packet
> there.)
> 
> Whe I wrote my previous posting, I was about to make a
> recommendation about from where to send the remote access packets.
> But I got distracted and sent the posting without elaborating on it.
> I will think this through and post what I learned. (May take some
> time...)
> 
> BTW, there is an example of accesses to PHY registers in
> ohci_initialize(), right after the comment "Check all of our ports".
> But since this only accesses local PHY registers, no PHY packets
> are involved there. So it's not much to learn from.
> 
> >+int hpsb_send_phy_remote_access(struct hpsb_host *host, int phyid)
> 
> The function can be demoted to static int if its caller stays in
> ieee1394_core.c. And you will of course need some more parameters
> later. hpsb_send_phy_remote_access() as well as hpsb_send_phy_config()
> could both use hpsb_make_phypacket().
> 
> I did not spot anything suspicious in your PHY packet sender so far.
> But I did not run your code yet.
> 
> >+        case 3:
> >+                dump_packet("send packet 800:", packet->header,
> >+                            packet->header_size);
> >+                break;
> >         case 2:
> >                 dump_packet("send packet 400:", packet->header,
> 
> Or you can use the patch from "svn diff -r 1313:1314" there, that
> would even print S3200 correctly. :-) (This patch does not depend on
> patches between 1299 and 1313.)
> -- 
> Stefan Richter
> -=====-=-=-= -=== =--==
> http://arcgraph.de/sr/
> 

-- 
Hakan Ardo



