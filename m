Message-ID: <3FAFBAC4.5080906@wldelft.nl>
From: Irv Elshoff <Irv.Elshoff@wldelft.nl>
MIME-Version: 1.0
Subject: Re: Iso Bandwidth Management and Exterally Triggered Cameras
References: <3FAD22F8.9080102@wldelft.nl> <1068353224.18076.101.camel@kino.dennedy.org> <3FAEA0C1.5070106@cs.tu-berlin.de> <3FAEA98B.5080704@wldelft.nl> <20031110084341.GA31235@localhost>
In-Reply-To: <20031110084341.GA31235@localhost>
Content-Type: multipart/alternative;
 boundary="------------070205040304070409040900"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 10 08:21:08 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arnem@informatik.uni-bremen.de>, linux1394 devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------070205040304070409040900
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Arne Caspari wrote:

>IMHO it should be sufficient to set the frame rate of the camera to 1.875 FPS 
>or 3.75 FPS and then set the external trigger.
>
The Sony DFW-X700 only supports 7.5 and 15 fps.  Being the optimist I 
am, I tried calling dc1394_set_video_framerate both before and after 
putting the cameras in trigger mode.  The call succeeds (returns 
DC1394_SUCCESS), but after I start iso transmission I don't get any 
images in either case.  (specifically, the first call to 
dc1394_dma_single_capture never returns).

Even if setting the frame rate to 1.875 would work, I would view this as 
a dirty hack - albeit a welcome dirty hack.  I think an elegant, 
fundamentally sound solution is going to involve extending the 1394 
libraries and/or drivers.

Cheers,
    Irv.

--------------070205040304070409040900
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
<head>
  <meta http-equiv="Content-Type" content="text/html;charset=ISO-8859-1">
  <title></title>
</head>
<body text="#000000" bgcolor="#ffffff">
Arne Caspari wrote:<br>
<blockquote type="cite" cite="mid20031110084341.GA31235@localhost">
  <pre wrap=""><!---->IMHO it should be sufficient to set the frame rate of the camera to 1.875 FPS 
or 3.75 FPS and then set the external trigger.</pre>
</blockquote>
The Sony DFW-X700 only supports 7.5 and 15 fps.&nbsp; Being the optimist I
am, I tried calling dc1394_set_video_framerate both before and after
putting the cameras in trigger mode.&nbsp; The call succeeds (returns
DC1394_SUCCESS), but after I start iso transmission I don't get any
images in either case.&nbsp; (specifically, the first call to
dc1394_dma_single_capture never returns).<br>
<br>
Even if setting the frame rate to 1.875 would work, I would view this
as a dirty hack - albeit a welcome dirty hack.&nbsp; I think an elegant,
fundamentally sound solution is going to involve extending the 1394
libraries and/or drivers.<br>
<br>
Cheers,<br>
&nbsp;&nbsp;&nbsp; Irv.<br>
</body>
</html>

--------------070205040304070409040900--




