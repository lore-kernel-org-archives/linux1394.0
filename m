From: =?koi8-r?B?7MHSyc/Oz9cg5MHOycnM?= <lariondan@yandex.ru>
Subject: Possible bug in ieee1394_channel_modify
Message-Id: <2966721402999120@web29g.yandex.ru>
Date: Tue, 17 Jun 2014 13:58:40 +0400
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="koi8-r"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

<div>Hi all.</div><div>=9A</div><div>In file main.c, func ieee1394_channel_=
modify, there is this:</div><div>=9A</div><div>if (c &gt; 31 &amp;&amp; c &=
lt; 64) {<br />=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A addr +=3D CSR_=
CHANNELS_AVAILABLE_LO;<br />=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A c=
 -=3D 32;<br />=9A=9A=9A=9A=9A=9A=9A } else if (c &lt; 64)<br />=9A=9A=9A=
=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A addr +=3D CSR_CHANNELS_AVAILABLE_HI;<b=
r />=9A=9A=9A=9A=9A=9A=9A else<br />=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=
=9A=9A return -1;</div><div>=9A</div><div>This seems strange, since in firs=
t if() we check whether c belongs to the LO register.</div><div>It would be=
 more logical to check in the second if() whether c belongs to the HI regis=
ter, i.e. compare it to 32, not 64.</div><div>=9A</div><div>-- <br />=E4=C1=
=CE=C9=C9=CC =EC=C1=D2=C9=CF=CE=CF=D7</div><div>=9A</div>



