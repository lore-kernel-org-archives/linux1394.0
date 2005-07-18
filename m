Message-ID: <42DC3F3C.70406@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 1394b Fiber Optic
References: <20050713142931.GK32480@kalle.ardoe.net> <42D5B8DC.4080008@s5r6.in-berlin.de> <20050714101511.GO32480@kalle.ardoe.net> <42D6CCED.1060903@s5r6.in-berlin.de> <20050715121943.GA26787@kalle.ardoe.net> <42D83EFF.7040700@s5r6.in-berlin.de> <20050718102616.GD26787@kalle.ardoe.net>
In-Reply-To: <20050718102616.GD26787@kalle.ardoe.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 18 16:48:53 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Hakan Ardo <hakan@debian.org>

Hakan Ardo wrote:
> I've now tried to send some remote access packages from
> hpsb_selfid_complete, but I'm getting no responces, please see attached
> patch. Is this a good place for sending those packages? Am I using the
> package sending interface correctly?

You will see ohci1394's message about a received PHY packet only
if you compiled with CONFIG_IEEE1394_VERBOSEDEBUG defined.

It should be possible to test sending remote access packets (and
thus hopefully getting remote reply packets in ohci1394) from
outside the kernel with 1394commander through raw1394:
# echo p 0x12345678 | 1394commander
(Insert the actual hex code of the first quadlet of the PHY packet
there.)

Whe I wrote my previous posting, I was about to make a
recommendation about from where to send the remote access packets.
But I got distracted and sent the posting without elaborating on it.
I will think this through and post what I learned. (May take some
time...)

BTW, there is an example of accesses to PHY registers in
ohci_initialize(), right after the comment "Check all of our ports".
But since this only accesses local PHY registers, no PHY packets
are involved there. So it's not much to learn from.

> +int hpsb_send_phy_remote_access(struct hpsb_host *host, int phyid)

The function can be demoted to static int if its caller stays in
ieee1394_core.c. And you will of course need some more parameters
later. hpsb_send_phy_remote_access() as well as hpsb_send_phy_config()
could both use hpsb_make_phypacket().

I did not spot anything suspicious in your PHY packet sender so far.
But I did not run your code yet.

> +        case 3:
> +                dump_packet("send packet 800:", packet->header,
> +                            packet->header_size);
> +                break;
>          case 2:
>                  dump_packet("send packet 400:", packet->header,

Or you can use the patch from "svn diff -r 1313:1314" there, that
would even print S3200 correctly. :-) (This patch does not depend on
patches between 1299 and 1313.)
-- 
Stefan Richter
-=====-=-=-= -=== =--==
http://arcgraph.de/sr/



