Message-ID: <02a401c2a0ee$9599a410$4a36200a@cornell>
From: "ICHIKAWA Yuji" <ichikawa@slab.tnr.sharp.co.jp>
References: <20021203215746.GE22262@phunnypharm.org>
 <1039168351.978.2.camel@paragon.slim>
 <1039297471.15292.20.camel@kino.dennedy.org>
Subject: Re: [linux1394 aPHY function]
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 11 00:24:07 2002
Content-Type: text/plain; 
 charset=iso-2022-jp
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Mr. Denney, and linux1394dev folks:

Hello, and thank your very much for your comments.

> No, it's not necessarily bad. Sending to the list is better in case it
> would have become lost in Ben's inbox. We encourage you to keep in touch
> and let us know about major problems that you may be able to help us out
> with.

Can I join linux1394-devel@lists.sourceforge.net?
If so, please register my private address, y.ich@f3.dion.ne.jp

> Manfred already contributed RAW1394_REQ_PHYPACKET.

I see.

> The above two are covered in the new libraw1394 function
> raw1394_phy_packet_write() from Manfred.

I see.

> > >     raw1394_remote_access_send
> > >         send a remote access packet
> > >     raw1394_remote_command_send
> > >         send a remote command packet
>
> I don't know these.

Remote access packet is a packet to read other node's PHY register remotely.
Remote command packet is a packet to let other(or local) node's port to be
disabled/suspended/resumed/etc remotely.
Difference between ping and remote access/command for sender is just content
of fields.

> > > [known problems]
> > > 1. When you set recv_phy_packets to 1, OHCI indicates an unexpected
error
> > > PHY packet after bus reset.
> > > Currently testlibraw calls raw1394_loop_iterate after issuing bus
reset. No
> > > treatment about external bus reset.

This phenomenon may be implementation dependent. I am using Sony's CXD3222AR
OHCI link chip.

> > > 2. OHCI indicates an ack missing after sending any PHY packet.
> > > Any PHY send API returns when getting an ack missing rather than
getting PHY
> > > response.
> > > Currently testlibraw calls raw1394_loop_iterate after calls of sending
PHY
> > > packets which expect responses.
> > > No treatment about the case of no response.
>
> interesting, ok.

Now I am using non-block mode to open raw1394 and implemented polling
version of loop iterate to treat time out.
I can provide this code, too.

Best regards,
-
ICHIKAWA, Yuji
System Technology Development Center
Corporate Research & Development Group
Sharp Corporation
TEL: +81-743-65-4529 FAX: +81-743-65-1841





