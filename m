Message-Id: <200501091307.j09D7XE01543@netlx050.vf.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: RE: my understanding about isochronous transmission
MIME-Version: 1.0
In-Reply-To: <7278c520eecd9d9951ae10edfe72828e@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan  9 05:08:19 2005
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Stefan Richter' <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

> The IEEE 1394 link layer spec clearly shows: When the link layer is in
"iso operation ready" state and receives a subaction gap indication from phy
layer, it transitions > into "async op ready" state. From there, it can only
go back to "iso op ready" after a cycle start packet was received or sent.

So, if i only need async op, can i disable the cycle master func in the
linux driver? Then the link layer will stop in the "async op ready" until
next bus reset. Is that true? Or can a Firewire network run without a cycle
master.=20

Rgrds,
Yuchen=20

-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net] On Behalf Of Stefan
Richter
Sent: 2005=C4=EA1=D4=C29=C8=D5 11:34
To: linux1394-devel@lists.sourceforge.net
Subject: RE: my understanding about isochronous transmission

Zhang Yuchen wrote:
> To my understanding, the Isochronous Channel Number doesnt guarantee=20
> the order of access, e.g. a node holding channel 63 can transmit=20
> packets before another node holding channel 0, if the former node wins=20
> the arbitration first. This introduces some non-deterministicity,=20
> which should be prevented amap in realtime field.

Yes. But the order of arbitration grants, which depends on bus topology, is
"nearly deterministic".

> Besides, I have another confusing point about isochronous=20
> transmission. In the book, it says the isochronous gap is 0.4us, so=20
> any node detecting this

(iso gap =3D ~0.04us)

> gap, can arbitrate for the isochronous access, if it needs to. When=20
> there is no node wishing to do isochronous transmission,  thereby the=20
> bus idle time will elapse to the subaction gap (10us), the=20
> asynchronous arbitratiion can

(subaction gap =3D ~10us or substantially less, depending on gap count)

> begin. My question is, if a node gets its iso packet ready too late,=20
> so it has missed the isochronous gap that is in the beginning of the=20
> current cycle, is it still able to do the iso arbitration in the rest=20
> of current cycle? or does it have to wait until the start of next=20
> cycle.

After a subaction gap was detected, iso transmissions have to be deferred
until after the next cycle start.

The IEEE 1394 link layer spec clearly shows: When the link layer is in "iso
operation ready" state and receives a subaction gap indication from phy
layer, it transitions into "async op ready" state. From there, it can only
go back to "iso op ready" after a cycle start packet was received or sent.
--
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-=3D ---=3D -=3D--=3D
http://arcgraph.de/sr/



-------------------------------------------------------
The SF.Net email is sponsored by: Beat the post-holiday blues Get a FREE
limited edition SourceForge.net t-shirt from ThinkGeek.
It's fun and FREE -- well, almost....http://www.thinkgeek.com/sfshirt
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel




