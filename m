content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: OHCI state machine question
Message-ID: <EDA0386667E99A4CAC673109B023D2B65E1278@exnswn2-syd.nexus.csiro.au>
From: <Keith.Bengston@csiro.au>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr  5 23:18:02 2005
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: willisfield@yahoo.com.cn
Cc: linux1394-devel@lists.sourceforge.net

You're right that the chart is for both isochronous and asychronous context=
s.

On my copy of the chart, the hardware does set active=3D0 as you expect. My=
 copy is "OHCI Specification Release 1.1. Figure 3-3". Do you have somethin=
g different?. This is how I see it:

When the hardware receives a packet which causes it to fill the DMA buffer =
associated with current descriptor, the hardware has to get a new descripto=
r which points to additional buffer space. To find the next descriptor it h=
as to examine the branch entry of the current descriptor. The flowchart sho=
ws the algorithm it uses to do that examination.=20

If the current descriptor is the last one in a chain, then the path through=
 the flowchart is dead=3D0 (yes), run=3D1 (yes), active=3D0 (no), set wake=
=3D0, fetch Z value of current descriptor, Z>0 (no), set active=3D0, done.=
=20

So active is set to zero as you expected.

-Keith


-----Original Message-----
From:	? ? [mailto:willisfield@yahoo.com.cn]
Sent:	Wed 4/6/2005 3:40 PM
To:	Bengston, Keith (ICT Centre, Marsfield)
Cc:	linux1394-devel@lists.sourceforge.net
Subject:	RE: OHCI state machine question
Hi,Keith
    Thank you!
    I still have two question:=20
    1, you had said :It is a "flow chart for processing a DMA context" and =
is executed each time an ISO packet is received. Do you mean the flow chart=
 is for an ISO DMA context? I think this flow chart is for Asynchronous and=
 Isochronous context.
   2, In the state,dead=3D0,run=3D1,active=3D1,Z>0, I know the descriptors =
are being processed. But when this successive descriptors is processed and =
come into the last descriptor whose Z value is 0. The active should be set =
to 0 by hardware. I don't see this in the flow chart, am I right?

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
???????????????



---------------------------------
Do You Yahoo!?
???????????????




