From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: unicap capture API
Message-ID: <20040325083042.GA25350@localhost>
Mime-Version: 1.0
Content-Type: text/plain-8bit
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 25 00:31:05 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

This Camerawire announcement reminds me: I uploaded my code for a generic=
 capture API to sourceforge.

Currently there are backends for v4l, v4l2, IIDC1394 cameras and The Imag=
ing Source=B4s
video-to-firewire converter. Support for DV will be added in the near fut=
ure.

IIDC 1394 support is independend from libdc1394 ( uses its own driver ). =
video-to-firewire
support also has its own driver and does not rely on the v4l2 driver ( wh=
ich is also available ).
The parts for bandwidth and channel allocation are also in there ( I disc=
ussed them earlier on this list ).

Code is released under GPL. You will have to checkout the CVS source if y=
ou want to have
a look at it. Current release is only meant as a technical preview though=
. Code cleanup and API
documentation have to be done before it will really be usefull to the pub=
lic.

There is also an application available using all the features. I just sub=
mitted univision.sourceforge.net
for approval and the source will get uploaded as soon as the project got =
approved.

Planned for the near future is a GTK widget using unicap to make the disp=
lay of a video stream in=20
GTK really simple.

Any feedback is highly appreciated!


   -Arne




