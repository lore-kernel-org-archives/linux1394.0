Subject: Re: [linux1394 aPHY function]
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1039168351.978.2.camel@paragon.slim>
References: <20021203215746.GE22262@phunnypharm.org>
	 <1039168351.978.2.camel@paragon.slim>
Message-Id: <1039297471.15292.20.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Dec  7 13:54:04 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jurgen Kramer <gtm.kramer@inter.nl.net>, ichikawa@slab.tnr.sharp.co.jp
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2002-12-06 at 04:52, Jurgen Kramer wrote:
> Is this something we need?

There is a small overlap with new functionality from Manfred Weihs
already accepted and merged (see below). Normally, we need someone with
time and interest to verify the patch before committing. I can put the
patch on SourceForge patch tracker in the meantime. There are other
patches we can put there too like one from Erik Anderson to improve sbp2
hotplug support under kernel 2.4.

> On Tue, 2002-12-03 at 22:57, Ben Collins wrote:
> > ----- Forwarded message from ICHIKAWA Yuji <ichikawa@slab.tnr.sharp.co.jp> -----
> > 
> > X-Server-Uuid: 27ae592e-8e63-468d-93a3-a739cea3603e
> > From: "ICHIKAWA Yuji" <ichikawa@slab.tnr.sharp.co.jp>
> > To: bcollins@debian.org
> > Subject: linux1394 aPHY function
> > X-WSS-ID: 11F814EF34007-01-01
> > X-Spam-Status: No, hits=-0.5 required=5.0 tests=DEAR_SOMEBODY version=2.20
> > X-Spam-Level: 
> > 
> > Dear Mr. Ben Collins:
> > 
> > How do you do?
> > My name is Ichikawa, working in Sharp Corporation.
> > 
> > I am an IEEE1394 engineer and appreciate your linux1394 efforts very much.
> > Since I have developed PHY LSI, I added aPHY functions to linux1394 for PHY
> > evaluation.

Thank you for taking an interest in Linux1394 and making a contribution.

> > I am not quite sure how many people hope these functions but I will be glad
> > if I can contribute linux1394.
> > I append the changed codes of ieee1394 drivers (based on 2.4.19 kernel) and
> > libraw1394 (based on 0.9.0).
> > 
> > (I don't know how to join open source projects, so I am afraid that these
> > manner (sending codes to a project administrator) would be bad.
> > If so, please point out it.)

No, it's not necessarily bad. Sending to the list is better in case it
would have become lost in Ben's inbox. We encourage you to keep in touch
and let us know about major problems that you may be able to help us out
with. 

> > What I did are,
> > [driver]
> > 1. added the module parameter "recv_phy_packets" in ohci1394.
> >     default value is 0.
> >     If you set it to 1, OHCI LINK indicates receiving PHY packets to
> > ohci1394.
> > 
> > 2. added three requests in raw1394.
> >     RAW1394_REQ_PHYREG_READ
> >         read request of PHY registers
> >     RAW1394_REQ_PHYREG_WRITE
> >         write request of PHY registers
> >     RAW1394_REQ_PHY_SEND
> >         send request of PHY packets.

Manfred already contributed RAW1394_REQ_PHYPACKET.

> > 3. added one indication in raw1394.
> >     RAW1394_REQ_PHY_RECEIVE
> >         indication of incoming PHY packets
> > 
> > [libraw1394]
> > # As seen in the following "known problems", the change of libraw1394 is not
> > quite mature.
> > 1. added seven APIs
> >     raw1394_phyreg_read
> >         read a PHY register
> >     raw1394_phyreg_write
> >         write to a PHY register
> >     raw1394_linkon_send
> >         send a linkon packet
> >     raw1394_phy_conf_send
> >         send a PHY configuration packet

The above two are covered in the new libraw1394 function
raw1394_phy_packet_write() from Manfred.

> >     raw1394_remote_access_send
> >         send a remote access packet
> >     raw1394_remote_command_send
> >         send a remote command packet

I don't know these.

> >     raw1394_set_phy_handler
> >         set phy handler for RAW1394_REG_PHY_RECEIVE in raw1394_loop_iterate
> > 
> > [known problems]
> > 1. When you set recv_phy_packets to 1, OHCI indicates an unexpected error
> > PHY packet after bus reset.
> > Currently testlibraw calls raw1394_loop_iterate after issuing bus reset. No
> > treatment about external bus reset.
> > 
> > 2. OHCI indicates an ack missing after sending any PHY packet.
> > Any PHY send API returns when getting an ack missing rather than getting PHY
> > response.
> > Currently testlibraw calls raw1394_loop_iterate after calls of sending PHY
> > packets which expect responses.
> > No treatment about the case of no response.
> > 

interesting, ok.

> > 
> > Any comments and sugesstions are welcome.
> > 
> > Best regards,
> > -
> > ICHIKAWA, Yuji
> > System Technology Development Center
> > Corporate Research & Development Group
> > Sharp Corporation
> > TEL: +81-743-65-4529 FAX: +81-743-65-1841
> > 
> > 
> > 
> > ----- End forwarded message -----




