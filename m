Message-Id: <200501082146.j08LkhE29949@netlx050.vf.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: RE: my understanding about isochronous transmission
MIME-Version: 1.0
In-Reply-To: <142f2a6225deb5c251e62c7e4f0ff57f@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan  8 13:48:23 2005
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Stefan Richter' <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Thanks for your comments.

Currently, i am investigating Firewire's applicability in realtime control
field, e.g. industry process. One important issue is the timing of
transactions on Firewire.

To my understanding, the Isochronous Channel Number doesnt guarantee the
order of access, e.g. a node holding channel 63 can transmit packets before
another node holding channel 0, if the former node wins the arbitration
first. This introduces some non-deterministicity, which should be prevented
amap in realtime field. But I would like to ask for feedback / comments
again: am I right? Did I miss anything?

Besides, I have another confusing point about isochronous transmission. In
the book, it says the isochronous gap is 0.4us, so any node detecting this
gap, can arbitrate for the isochronous access, if it needs to. When there is
no node wishing to do isochronous transmission,  thereby the bus idle time
will elapse to the subaction gap (10us), the asynchronous arbitratiion can
begin. My question is, if a node gets its iso packet ready too late, so it
has missed the isochronous gap that is in the beginning of the current
cycle, is it still able to do the iso arbitration in the rest of current
cycle? or does it have to wait until the start of next cycle.=20

To illustrate my question more clearly, I give a simple example.=20
Say we have only 2 nodes connected thru Firewire, and only one is sending
data to another by one iso channel. In a certain cycle, the sending node
gets its data ready a bit late, so it missed the iso gap in the beginning of
that cycle. Now when can it send the data? If it has to wait until next
cycle, there will be a big delay, which is not good and not necessary,
because in the rest of the cycle, the bus is not used at all.=20

Any answer or suggestion about the two questions is welcome.
Btw, I hope someone in this community is also interested in the related
domain, e.g. about how to use Firewire in realtime control field. If yes,
pls tell me, and maybe there can be a deeper or broader discussion.=20

Best regards,
Yuchen=20=20=20=20

=20=20=20

-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net] On Behalf Of Stefan
Richter
Sent: 2005=C4=EA1=D4=C28=C8=D5 14:19
To: linux1394-devel@lists.sourceforge.net
Subject: Re: my understanding about isochronous transmission

Dominic Curran wrote:
> The book is correct.  You must allocate both channel and bandwidth,=20
> otherwise undetermined bad things will happen.
>=20
> e.g. One node is already sending iso on channel 1 (which it has=20
> allocated), and your node is plugged in and blindly starts to send on=20
> channel 1 without checking/allocating channel with the IRM.  Your host=20
> controller would either fail to send your iso data or data would be=20
> sent and the bus would get messed up.  Either way this scenario does=20
> not seem to be good.
>=20
> IMO, You should not ignore iso resource management.
...
>>  From: "Zhang Yuchen"
...
>> according to the book <<Firewire System Architecture>> 2e, "Node=20
>> wishing to perform isochronous transfers must first obtain an=20
>> isochronous channel number via the CHANNELS_AVAILABLE register", and=20
>> "isochronous nodes must access the BANDWIDTH_AVAILABLE register to=20
>> request the bandwidth needed to perform their isochronous transfers."

Not exactly correct, see below.

>> To my understanding, these two are
>> needed for Isochronous Resource Management, BUT not necessary for=20
>> isochronous transmission. In other words, one node can win the=20
>> isochronous arbitration and do some isochronous transfers, even it=20
>> didnt access the CHANNELS_AVAILABLE and BANDWIDTH_AVAILABLE.

You are both correct. Isochronous resource allocation is performed in a
cooperative manner. Nevertheless, iso resource allocation is mandatory. You
may only omit it if you definitely know that your software will be used in a
controlled environment were iso traffic will never exceed resources.

>> Like what I see in raw1394.c,
>> in handle_iso_send, nothing is done for "allocation of a channel=20
>> number and bandwidth" before calling the hpsb_send_packet.

Raw1394 only provides access but does not implement access policy. The
reason is simple: Iso talker, iso listener, and iso resource allocator may
all be different nodes. Two usual cases are:
  - A future listener node allocates resources, then instructs
    another node to start transmission, and listens to him. Later
    it instructs him to stop transmission, then de-allocates
    resources. Or
  - a node wishing to talk allocates resources, then starts to
    transmit. (He does so because the user pressed a button, or
    because software on another node told him to begin transmission.)
    Later the node stops transmitting (again because of local or
    remote command), then de-allocates resources.

IEEE 1394 itself does not prescribe who allocates (the talker, one of the
listeners, or a third party). Maybe some high-level protocol specifications
give instructions about which node assumes the role of resource allocator,
but I am not familiar with any of such specs.

Therefore, raw1394 or libraw1394 cannot allocate resources automatically.
Application software programmers, including firmware programmers, need to
figure out which node is responsible for allocation.

Another remark: Isochronous resource allocation is only complete with
_reallocation_ and _deallocation_.
--
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-=3D ---=3D -=3D---
http://arcgraph.de/sr/



-------------------------------------------------------
The SF.Net email is sponsored by: Beat the post-holiday blues Get a FREE
limited edition SourceForge.net t-shirt from ThinkGeek.
It's fun and FREE -- well, almost....http://www.thinkgeek.com/sfshirt
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel




