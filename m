Subject: RE: Minimize the latancy of DVTS
Message-ID: <OF1C36CDA2.E3D4C7BA-ONC1256CDA.00037666@guardianit.se>
From: "Mathias Sundman" <Mathias.Sundman@sungard.se>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 16:55:01 2003
Content-type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Dan Dennedy <dan@dennedy.org>, Dan Maas <dmaas@maasdigital.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

> Don't know if I'm helping or obscuring the understanding though...

Well, you=B4re all helping me understand that this was harder than
I first thought :-) I just wanted to get rid of some annoying
buffering in dvts, and ended up in this mess!

Now I only have who ways to get further. Either I have to almost
give up and use a "frame oriented" buffer under-/over-flow protection
sheme, and then I might as well go back and use dv1394.

Or, I have to figure out how to get those timestamps right. If I
would make an attempt at using the cycle_offset value, where do I
get it from? Would you, Dan, have to change the rawiso API to
make it availible in the xmit handler, or could I bypass libraw
and get it from elsewhere (just for testing)?

Regards
      Mathias





