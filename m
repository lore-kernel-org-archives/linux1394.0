Content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: Question about AV/C
Date: Thu, 6 Jul 2006 14:54:43 -0500
Message-ID: <4AFF08648F84D148980B76B49C33433307144A99@dlee05.ent.ti.com>
From: "Curran, Dominic" <dcurran@ti.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Xing Qianqian(Henry)" <xingqq@21com.com>, linux1394-devel@lists.sourceforge.net


When you press the 'Record' button on the DV device _NO_ AV/C command
will be transmitted on the 1394 bus.=20

So what you are seeing (or in this case not seeing) is correct.

Of course if you send an AV/C command from the PC to the DV (AV/C
Device) then this will appear on the bus (again this is what you are
reporting seeing).

dom


-----Original Message-----
From: linux1394-devel-bounces@lists.sourceforge.net
[mailto:linux1394-devel-bounces@lists.sourceforge.net] On Behalf Of Xing
Qianqian(Henry)
Sent: Thursday, July 06, 2006 4:55 AM
To: linux1394-devel@lists.sourceforge.net
Subject: Question about AV/C

DV is connected to the 1394 card. When press the DV record button, the
1394
card should get the RECORD  AV/C command
automatically. But when I debug this function, I found no RECORD command
received. But I can get the response from DV after
I send some AV/C command to DV. So maybe some interaction between the DV
and
1394 card should be taken firstly?

Could anyone here help me?=20

BTW: I'm using the DV made by SONY.

Thank you!

Xing Qianqian(Henry)
010-62082809,62081361,62081961 - 201
xingqq@21com.com
http://www.21com.com
Privacy Declaration
*****************************************************************
This e-mail and its attachments contain confidential information from
21COM,
which is intended only for the person or entity whose address is listed
above. Any use of the information contained herein in any way
(including,
but not limited to, total or partial disclosure, reproduction, or
dissemination) by persons other than the intended recipient(s) is
prohibited. If you receive this e-mail in error, please notify the
sender by
phone or email immediately and delete it!
*****************************************************************=20=20



Using Tomcat but need to do more? Need to support web services,
security?
Get stuff done quickly with pre-integrated technology to make your job
easier
Download IBM WebSphere Application Server v.1.0.1 based on Apache
Geronimo
http://sel.as-us.falkag.net/sel?cmd=3Dlnk&kid=3D120709&bid=3D263057&dat=3D1=
21642
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel



