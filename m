content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: OHCI state machine question
Message-ID: <EDA0386667E99A4CAC673109B023D2B65E1274@exnswn2-syd.nexus.csiro.au>
From: <Keith.Bengston@csiro.au>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr  5 19:46:42 2005
Content-Type: text/plain; charset="GB2312"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: willisfield@yahoo.com.cn
Cc: linux1394-devel@lists.sourceforge.net

The diagram is not a proper state transition diagram. It is a "flow chart f=
or processing a DMA context" and is executed each time an ISO packet is rec=
eived, beginning from the "start" bubble.=20

"Done" only means that processing of the current packet is complete.=20

-Keith

-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net [mailto:linux1394-devel-a=
dmin@lists.sourceforge.net] On Behalf Of willisfield@yahoo.com.cn
Sent: Wednesday, 6 April 2005 2:35 AM
To: linux1394-devel@lists.sourceforge.net
Subject: OHCI state machine question


Hi,
I'm reading the 1394 Open Host Controller Interface Specification, I cann't=
 understand the state machine of ContextControl registers. In the branch of=
 dead=3D0,run=3D1,active=3D1,Z>0,it fall into a done state. I think in this=
 state, the new descriptor will be processed, But I found the active will a=
lways be 1. In this state, the wake bit is "don't care", how to make this s=
tate machine to a new state?
Thanks for your reading and any answer is appreatiated!




Do You Yahoo!?
=D7=A2=B2=E1=CA=C0=BD=E7=D2=BB=C1=F7=C6=B7=D6=CA=B5=C4=D1=C5=BB=A2=C3=E2=B7=
=D1=B5=E7=D3=CA



