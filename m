Subject: video1394 bug
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
Message-Id: <1058345770.496.45.camel@hobbes>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 16 01:54:03 2003
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I recently tested a format7 camera which caused a problem with DMA
capture (video1394).

If camera A sends a 64x64 image, with 64 bytes per packet (bpp) and the
DMA buffer size is 6 frames, I experience a systematic kernel panic
(shift-lock and scroll-lock leds blinking). Only one did I get an error
message:

hobbes kernel: Kernel Panic: dma_region_find: offset 24576 beyond end of
DMA mapping.

(note that 64 x 64 x 6 =3D 24576)

Another camera (B) which has a bpp of 80 for a 64x64 image does not
crash. Since this specific setup will have some trailing padding bytes I
thought it might be a padding issue. Trying camera A with 128x64 image
and 128bpp (no padding) did not crash the kernel.

And of course, both cameras work perfectly fine at higher resolutions.

Any idea/recommendations on what might be going on, or on how to debug
further?

Damien

--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html




