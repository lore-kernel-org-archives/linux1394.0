Subject: Re: bug in libavc1394
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <OF824E28B8.CE5531BB-ON48256C6F.002660F7-48256C6F.002CDFE2@itri.org.tw>
References: <OF824E28B8.CE5531BB-ON48256C6F.002660F7-48256C6F.002CDFE2@itri.org.tw>
Message-Id: <1037121995.29838.120.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 12 09:34:03 2002
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: LYChen@ITRI.ORG.TW
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>, joe@ITRI.ORG.TW

I assume you have a simple fix you put into place already to make it
work for you, but can you try my recommended fix?
In avc1394_internal.c:avc_fcp_handler(), use this if block instead:

    if (response && length > 3) {
	if ( *((quadlet_t*)data) !=3D 0)
	        memcpy(g_fcp_response, data, length);
    }


I believe this is safe because I can not find a situation where a
meaningful response would be less than one quadlet or where the firt
quadlet is completely 0.


On Tue, 2002-11-12 at 03:07, LYChen@ITRI.ORG.TW wrote:
> I tested the program using libavc1394-0.4.1, and the program
> would not block when the situation occured. But I found that the
> variable "*response" in "avc1394_transaction_block" is NULL
> when the situation occurs. Actually the AVC response data has
> been  stored in "g_fcp_response", but the program does not put
> the data in "*response". Therefore we get NULL when the
> situation occurs.
>=20
> ----- Original Message -----
> From: "Dan Dennedy" <dan@dennedy.org>
> To: <LYChen@itri.org.tw>
> Cc: "linux1394-devel" <linux1394-devel@lists.sourceforge.net>; <
> joe@itri.org.tw>
> Sent: Saturday, November 09, 2002 10:43 AM
> Subject: Re: bug in libavc1394
>=20
> > Hi, I maintain libavc1394. I have modified it already since the version
> > you have to poll the raw1394 fd before calling raw1394_loop_iterate().
> > This fixes the blocking issue. I am trying to understand the order of
> > the response/request packet issue and how that manifests itself up
> > through libraw1394 and the fcp callback. Are you saying that without the
> > test in your patch and when the situation occurs, then libavc1394 does
> > not receive the response data?
> > Can you test the current release version of libavc1394 to see if it
> > fixes your problem as is?
> >
> > On Thu, 2002-11-07 at 22:15, LYChen@ITRI.ORG.TW wrote:
> > >
> > >
> > > Hi, I am the first time to propose here.
> > >
> > > I wrote a program using libavc1394-0.3.1 and libraw1394-0.9.0
> > > in Linux kernel 2.4.18 to send AVC commands to an AVC device.
> > > When I tested my program, it sometimes hanged. I found that
> > > this situation always happened when two interrupts occured
> > > successively. These two interrupts are "Got RSPkt interrupt"
> > > and "Got RQPkt interrupt". These are messages in ohci1394.c.
> > > They indicate "got Response Packet" and "got Request Packet"
> > > respectively. I will describe the reason below.
> > >
> > > When the program used "avc1394_transaction_block" (I used
> > > avc1394_transaction_block in my program), it would call
> > > "avc1394_send_command_block" (avc1394_simple.c line 135).
> > > Then the program finally called the system call "write" to
> > > send the packet, and called "raw1394_loop_iterate" to wait for
> > > the response packet. (See "raw1394_write" in
> > > libraw1394-0.9.0/src/readwrite.c)
> > >
> > > If those two interrupts occured successively, the 1394 driver
> > > would process the latter interrupt first. This interrupt indicate
> > > that we got the write request packet sent by the AVC devcie with
> > > AVC response data. Therefore the AVC response data would be
> > > stored in g_fcp_response first. Next, it would process the former
> > > interrupt which indicate that we got write response packet, and
> > > the procedure would return to "avc1394_transaction_block". Then
> > > the program called "raw1394_loop_iterate" (avc1394_simple.c
> > > line 141) to wait for AVC response data. But the data has gotten,
> > > so the program would hang in the system call "read".
> > > (/libraw1394-0.9.0/src/eventloop.c line 25) (It would call
> > > "raw1394_read" in ieee1394/raw1394.c, and hanged at line 392)
> > >
> > > We added some code as below to fix this bug.
> > >
> > > avc1394_simple.c :
> > >
> > > quadlet_t avc1394_transaction (raw1394handle_t handle, nodeid_t node,
> > >??????????????????????????? quadlet_t quadlet, int retry)
> > > {
> > >?????? .....
> > >?????? do {
> > >???????????? .....
> > >?????? }
> > >
> > > +???? if(g_fcp_response[0] =3D=3D 0) {
> > >???????????? raw1394_loop_iterate(handle);
> > > +???? }
> > >
> > > quadlet_t *avc1394_transaction_block (raw1394handle_t handle, nodeid_t
> > > node,
> > >?????????????????????????????????? quadlet_t *buf, int len, int retry)
> > > {
> > >?????? .....
> > >?????? do {
> > >???????????? .....
> > >?????? }
> > >
> > > +???? if(g_fcp_response[0] =3D=3D 0) {
> > >???????????? raw1394_loop_iterate(handle);
> > > +???? }
> > >
> > >
> > >
> > >
> > >
> > >
> > > -------------------------------------------------------
> > > This sf.net email is sponsored by: See the NEW Palm
> > > Tungsten T handheld. Power & Color in a compact size!
> > > http://ads.sourceforge.net/cgi-bin/redirect.pl?palm0001en
> > > _______________________________________________
> > > mailing list linux1394-devel@lists.sourceforge.net
> > > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> >
> >
>=20
>=20
>=20
>=20
> N=18=C2=AC=C2=B1=C3=B9=DE=B5=E9=9A=8AX=C2=AC=C2=B2=C2=9A'=C2=B2=C2=8A=C3=
=9Eu=C2=BC=C2=93=C2=86)=C3=A4=19=C3=A7=C2=A4Y=C3=A9\=C2=A2g=C2=AD=C2=A2=07=
=C2=9E=C2=92=17=C2=9A=C2=BD=C3=A9=C3=A1=C2=B6=C3=9A=7F=C3=BE=C3=98b=C2=9EH=
=1EzG(=C2=9B=C3=BB=1F=C2=99=C2=A8=C2=A5=C2=8Ax%=C2=8A=C3=8Be=C2=8A{=C2=B1=
=C3=97=7Fxu=C3=AB=DE=96X=C2=AC=C2=B6=C3=8B(=C2=BA=C2=B7=1E~=C2=8A=C3=A0zw=
=C2=AD=C2=86=C3=9Bi=C2=B3=C3=BF=C3=A5=C2=8A=C3=8Bl=C2=B2=C2=8B=C2=ABq=C3=A7=
=C3=A8=C2=AE=07=C2=A7z=C3=9F=C3=A5=C2=8A=C3=8Bl=C3=BEX=C2=AC=C2=B6)=DF=A3=
=C3=B9b=C2=9E=C3=ACu=C3=9F=C3=9E=1Dz=C3=B7=C2=A5





