MIME-Version: 1.0
Reply-To: dcurran@ti.com
From: "Dominic Curran" <a0214451@dlemailx.itg.ti.com>
Message-Id: <1105228278.mailspinnerdV5.1l@localhost>
Subject: Re: RE: my understanding about isochronous transmission
Content-Type: text/plain-8bit
Content-Transfer-Encoding: quoted-printable
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan  8 15:52:08 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Zhang Yuchen <y.zhang-4@student.utwente.nl>
Cc: 'Stefan Richter' <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

I haven't used the iso API in Linux so I can't comment directly here, but=
 I have used it in the OS from Redmond; In that case you had to queue up =
a few iso packets in a scatter gather list and feed them to OHCI's DMA.

This meant that you didn't have to feed the packet to the hardware exactl=
y at the correct time, instead the hardware walked the scatter gather lis=
t and took the next packet when it needed it, thus the hardware made sure=
 that iso packets when out aut the=20
correct time (also adding the correct time stamp as I remember).

Thus the scatter gather list provided enough buffering that iso packets w=
hen out ever cycle, and as long as your CPU could keep up with adding new=
 packet to the end of the scatter gather list then there was no missed pa=
ckets (and in the case of sending=20
DV there was no blockiness in the video).

Now, if you have to generate iso packets on the fly (in realtime) and fee=
d them to the hardware then it seems to me that you are going to need a r=
ealtime OS (and enough CPU cycles to accomodate whatever you are doing) a=
nd I can't think of a way around=20
this. =20

As I mentioned I haven't done this with the Linux API, but I can only ima=
gine that the theory of creating a scatter gather list and buffering is v=
ery simular, because the hardware is the same (i.e. OHCI).

I also agree with Stefan's earlier point that iso resource management may=
be omitted only if you are using your software in a controlled environmen=
t where all other nodes know in advance how iso resources will be managed=
.=20

Regards
dom


---------Included Message----------
>Date: Sat, 8 Jan 2005 22:46:42 +0100
>From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
>To: "'Stefan Richter'" <stefanr@s5r6.in-berlin.de>, <linux1394-devel@lis=
ts.sourceforge.net>
>Subject: RE: my understanding about isochronous transmission
>
>Thanks for your comments.
>
>Currently, i am investigating Firewire's applicability in realtime contr=
ol
>field, e.g. industry process. One important issue is the timing of
>transactions on Firewire.
>
>To my understanding, the Isochronous Channel Number doesnt guarantee the
>order of access, e.g. a node holding channel 63 can transmit packets bef=
ore
>another node holding channel 0, if the former node wins the arbitration
>first. This introduces some non-deterministicity, which should be preven=
ted
>amap in realtime field. But I would like to ask for feedback / comments
>again: am I right? Did I miss anything?
>
>Besides, I have another confusing point about isochronous transmission. =
In
>the book, it says the isochronous gap is 0.4us, so any node detecting th=
is
>gap, can arbitrate for the isochronous access, if it needs to. When ther=
e is
>no node wishing to do isochronous transmission,  thereby the bus idle ti=
me
>will elapse to the subaction gap (10us), the asynchronous arbitratiion c=
an
>begin. My question is, if a node gets its iso packet ready too late, so =
it
>has missed the isochronous gap that is in the beginning of the current
>cycle, is it still able to do the iso arbitration in the rest of current
>cycle? or does it have to wait until the start of next cycle.=20
>
>To illustrate my question more clearly, I give a simple example.=20
>Say we have only 2 nodes connected thru Firewire, and only one is sendin=
g
>data to another by one iso channel. In a certain cycle, the sending node
>gets its data ready a bit late, so it missed the iso gap in the beginnin=
g of
>that cycle. Now when can it send the data? If it has to wait until next
>cycle, there will be a big delay, which is not good and not necessary,
>because in the rest of the cycle, the bus is not used at all.=20
>
>Any answer or suggestion about the two questions is welcome.
>Btw, I hope someone in this community is also interested in the related
>domain, e.g. about how to use Firewire in realtime control field. If yes=
,
>pls tell me, and maybe there can be a deeper or broader discussion.=20
>
>Best regards,
>Yuchen   =20
>
>  =20
>
>-----Original Message-----
>From: linux1394-devel-admin@lists.sourceforge.net
>[mailto:linux1394-devel-admin@lists.sourceforge.net] On Behalf Of Stefan
>Richter
>Sent: 2005=C4=EA1=D4=C28=C8=D5 14:19
>To: linux1394-devel@lists.sourceforge.net
>Subject: Re: my understanding about isochronous transmission
>
>Dominic Curran wrote:
>> The book is correct.  You must allocate both channel and bandwidth,=20
>> otherwise undetermined bad things will happen.
>>=20
>> e.g. One node is already sending iso on channel 1 (which it has=20
>> allocated), and your node is plugged in and blindly starts to send on=20
>> channel 1 without checking/allocating channel with the IRM.  Your host=
=20
>> controller would either fail to send your iso data or data would be=20
>> sent and the bus would get messed up.  Either way this scenario does=20
>> not seem to be good.
>>=20
>> IMO, You should not ignore iso resource management.
>...
>>>  From: "Zhang Yuchen"
>...
>>> according to the book <<Firewire System Architecture>> 2e, "Node=20
>>> wishing to perform isochronous transfers must first obtain an=20
>>> isochronous channel number via the CHANNELS_AVAILABLE register", and=20
>>> "isochronous nodes must access the BANDWIDTH_AVAILABLE register to=20
>>> request the bandwidth needed to perform their isochronous transfers."
>
>Not exactly correct, see below.
>
>>> To my understanding, these two are
>>> needed for Isochronous Resource Management, BUT not necessary for=20
>>> isochronous transmission. In other words, one node can win the=20
>>> isochronous arbitration and do some isochronous transfers, even it=20
>>> didnt access the CHANNELS_AVAILABLE and BANDWIDTH_AVAILABLE.
>
>You are both correct. Isochronous resource allocation is performed in a
>cooperative manner. Nevertheless, iso resource allocation is mandatory. =
You
>may only omit it if you definitely know that your software will be used =
in a
>controlled environment were iso traffic will never exceed resources.
>
>>> Like what I see in raw1394.c,
>>> in handle_iso_send, nothing is done for "allocation of a channel=20
>>> number and bandwidth" before calling the hpsb_send_packet.
>
>Raw1394 only provides access but does not implement access policy. The
>reason is simple: Iso talker, iso listener, and iso resource allocator m=
ay
>all be different nodes. Two usual cases are:
>  - A future listener node allocates resources, then instructs
>    another node to start transmission, and listens to him. Later
>    it instructs him to stop transmission, then de-allocates
>    resources. Or
>  - a node wishing to talk allocates resources, then starts to
>    transmit. (He does so because the user pressed a button, or
>    because software on another node told him to begin transmission.)
>    Later the node stops transmitting (again because of local or
>    remote command), then de-allocates resources.
>
>IEEE 1394 itself does not prescribe who allocates (the talker, one of th=
e
>listeners, or a third party). Maybe some high-level protocol specificati=
ons
>give instructions about which node assumes the role of resource allocato=
r,
>but I am not familiar with any of such specs.
>
>Therefore, raw1394 or libraw1394 cannot allocate resources automatically.
>Application software programmers, including firmware programmers, need t=
o
>figure out which node is responsible for allocation.
>
>Another remark: Isochronous resource allocation is only complete with
>_reallocation_ and _deallocation_.
>--
>Stefan Richter
>-=3D=3D=3D=3D=3D-=3D-=3D-=3D ---=3D -=3D---
>http://arcgraph.de/sr/
>
>
>
>-------------------------------------------------------
>The SF.Net email is sponsored by: Beat the post-holiday blues Get a FREE
>limited edition SourceForge.net t-shirt from ThinkGeek.
>It's fun and FREE -- well, almost....http://www.thinkgeek.com/sfshirt
>_______________________________________________
>mailing list linux1394-devel@lists.sourceforge.net
>https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>
>
>-------------------------------------------------------
>The SF.Net email is sponsored by: Beat the post-holiday blues
>Get a FREE limited edition SourceForge.net t-shirt from ThinkGeek.
>It's fun and FREE -- well, almost....http://www.thinkgeek.com/sfshirt
>_______________________________________________
>mailing list linux1394-devel@lists.sourceforge.net
>https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>
---------End of Included Message----------





