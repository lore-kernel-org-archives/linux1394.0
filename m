Subject: Re: Resolution used to capture from a DV Camcorder
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3F3B3E21.1040709@fernuni-hagen.de>
References: <3F3B3E21.1040709@fernuni-hagen.de>
Message-Id: <1060868844.23297.188.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug 14 10:16:09 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Block <Alexander.Block@fernuni-hagen.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 2003-08-14 at 03:45, Alexander Block wrote:
> I am using a Sony MiniDV Camcorder (DCR-PC110E) connected to my linux
> box via Firewire. I am already able to get a snapshot using
> libraw1394. The received image is a 720x576x3. I am wondering if this
> is the only resolution that could be used when connected to a 1394
> device. Is it possible to use another (higher) resolution ? How can I
> set/get information about the abilities of the camcorder, similar to
> the VIDIOCS*,VIDIOPWCS* known from the video4linux ioctl ?

DV cameras are fixed resolution except for some 16:9 anamorphic cameras.
Other cameras have different resolutions like Digital Camera:
http://www.tele.ucl.ac.be/PEOPLE/DOUXCHAMPS/ieee1394/cameras/
These types of cameras are not very suitable for portable usage, and
they are not good for traditional PAL/NTSC video output except under
special circumstances where there is heavy post processing to make it
so.
Yet another class of cameras are MPEG-2 cameras including the Sony
MicroMVs (standard definition -- 720x576 as well), and the JVC JY-HD10U
HD camera. Oh, yeah, there are other HD DV variants such as Panasonic
DVCPRO HD.
The only real information to get out of the camcorder is control
information via AV/C. See http://sf.net/projects/libavc1394/ and
http://www.1394ta.com/Technology/Specifications/specifications.htm
But, nothing in these is similar enough to some of the v4l ioctls that
you are looking for. Essentially, there are a couple of bits in the DV
packets you can check to see if it is NTSC or PAL, and whether it is
widescreen or not. See http://sf.net/projects/libdv/ and
http://sf.net/projects/kino/ for information.





