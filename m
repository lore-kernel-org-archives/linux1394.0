Message-ID: <2610.62.104.119.28.1115452622.squirrel@mailhost.uni-koblenz.de>
Subject: sometimes(!) hang while dma_single_capture
From: xena@uni-koblenz.de
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May  7 00:57:46 2005
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

 I wrote a little test program that captures a single frame by
 dma_single_capture(...).
 With a Unibrain Fire-i 1.2 - Cam there are no problems. In a loop I can
 capture as much pictures as I want.
 But when I use a SONY DFW-X700 v1.60D the program sometimes hangs at
 dma_single_capture(...), it seems as if its waiting for a frame without
 success. dma_single_capture_poll returns immediately without success. The
 strange thing is that sometimes it works and I get a frame and sometimes
 not...
 By the way: With coriander the SONY DFW-X700 v1.60D works without any
 problems!

 I hope that somebody of you can help me.

 Thank you,
 Bye,
 Sarah





