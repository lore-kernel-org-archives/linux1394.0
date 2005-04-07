content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: OHCI state machine question
Message-ID: <EDA0386667E99A4CAC673109B023D2B65E1282@exnswn2-syd.nexus.csiro.au>
From: <Keith.Bengston@csiro.au>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr  7 18:54:07 2005
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: willisfield@yahoo.com.cn
Cc: linux1394-devel@lists.sourceforge.net

> Yesday, I did the test again and found the active bit's value remain=20
> unchaged!

> The test is like this: In the dma_trm_flush function,if( run=3D=3D1) and =
active=20
> =3D=3D1,I will let the processor wait for active bit change to active =3D=
=3D0=20
> situation in a while loop.

> Every time I can see the value of ContextControl register is 0x8400, the=
=20
> active bit remain unchaged, while Z=3D=3D0 !


So, you're putting a packet in the queue, then at the end of the routine yo=
u're spinning in a tight loop, waiting for Active to go to zero when the ha=
rdware has transmitted all the available packets. I agree Active should go =
to zero. If it doesn't something weird is happening. (The failed test must =
cause your PC to lock up.) I don't have any great ideas for figuring it out=
, except to say that maybe you're not seeing the true value of Active. Try =
some other approach.

Along similar lines, I had a  problem with the NEC chips that my firewire i=
nterface uses. I find that when a IsoReceive context stops, ie when process=
ing reaches a context with branchAddress having Z=3D0, reading of the comma=
ndPtr register doesn't return a value with the Z field set 0. It returns th=
e last branchAddress value which did not have Z=3D0. For a while I couldn't=
 work out why the contexts were stopping when it seemed the the Z field was=
 not 0. Eventually, I added a proc directory entry that allowed me to see t=
he in-memory chain of the stopped context program, and that rather than try=
ing to read the card registers pointed me to the real trouble.

If you want to discuss the specifics further, just email me direct: we've p=
robably bored the list members long enough.

-Keith


=20



---------------------------------
Do You Yahoo!?
???????????????




