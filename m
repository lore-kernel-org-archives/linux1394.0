Message-ID: <3FAE6DAC.3040700@wldelft.nl>
From: Irv Elshoff <Irv.Elshoff@wldelft.nl>
MIME-Version: 1.0
Subject: Re: Iso Bandwidth Management and Exterally Triggered Cameras
References: <3FAD22F8.9080102@wldelft.nl> <1068353224.18076.101.camel@kino.dennedy.org>
In-Reply-To: <1068353224.18076.101.camel@kino.dennedy.org>
Content-Type: multipart/alternative;
 boundary="------------050603060706090807020308"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov  9 08:39:06 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------050603060706090807020308
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Dan Dennedy wrote:

> Wow, 20 cameras at once.

Theoretically. In practice I think six cameras is going to to be the max.

> AFAIK, the Linux1394 drivers, libraw1394, and libdc1394 are NOT 
> allocating any bandwidth.

I think you're wrong.  See below.

>>The IRM gets a 
>>greater bandwidth claim ... than strictly required ...
>>    
>>
>How are you observing this?
>
I can only run three cameras at 400 Mb/s and one at 200 Mb/s.

>The transmitter is the end point responsible for allocating bandwidth,
>not the receiving program (libdc1394). I think your cameras are
>allocating bandwidth with the IRM.
>
No, the cameras don't do anything except send images.  According to the 
IIDC 1.3 standard published by the 1394 Trade Association, quote:

    3.1 Bus Management

    [A] node on the IEEE 1394 bus, such as a computer, acts as the
    camera controller. In order for the camera to perform any action,
    the camera controller must access the camera control registers... A
    camera ... is a passive device. It initiates no actions of its own.
    The camera is neither Isochronous manager capable nor full bus
    manager capable. The camera is also not cycle master capable. ... In
    order for the camera to perform any action, it must be connected to
    other IEEE 1394 nodes. At a minimum, there must be ... an
    Isochronous manager capable node. In addition, there must be some
    node that is running application software that implements the
    protocol described in this standard.

    The camera controller is responsible for the following activities
    related to camera operation:

       1. ...
       2. ...
       3. Initialize the camera control registers for a desired video
          mode, frame rate, etc.
       4. Allocate Isochronous resources needed by the camera
          (Isochronous channel number and bandwidth, as needed for the
          selected video mode)
       5. ...
       6. Instruct the camera to start sourcing Isochronous video data

End quote.

Since the cameras don't allocate bandwidth, the only other possibility 
is the "application software", i.e., my program, libraries and/or the 
kernel drivers.  In fact, I've seen bandwidth stuff in the driver source 
(2.4.22).  I've also seen a table-based translation of format, mode and 
frame rate into "quadlets per packet", which appears to be translated 
somewhere else into the bandwidth allocation units (time slices of about 
20 nanoseconds) used by the IRM.

Hopefully someone on this list can shed some light on how (and where 
exactly) this is done.

Cheers,
    Irv Elshoff.

--------------050603060706090807020308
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
Dan Dennedy wrote:<br>
<blockquote type="cite"
 cite="mid1068353224.18076.101.camel@kino.dennedy.org"><!---->Wow, 20
cameras at once.</blockquote>
Theoretically. In practice I think six cameras is going to to be the
max.<br>
<blockquote type="cite"
 cite="mid1068353224.18076.101.camel@kino.dennedy.org">AFAIK, the
Linux1394 drivers, libraw1394, and libdc1394 are NOT allocating any
bandwidth.</blockquote>
I think you're wrong.&nbsp; See below.<br>
<blockquote type="cite"
 cite="mid1068353224.18076.101.camel@kino.dennedy.org">
  <blockquote type="cite">
    <pre wrap="">The IRM gets a 
greater bandwidth claim ... than strictly required ...
    </pre>
  </blockquote>
  <pre wrap=""><!---->How are you observing this?</pre>
</blockquote>
I can only run three cameras at 400 Mb/s and one at 200 Mb/s.<br>
<blockquote type="cite"
 cite="mid1068353224.18076.101.camel@kino.dennedy.org">
  <pre wrap="">The transmitter is the end point responsible for allocating bandwidth,
not the receiving program (libdc1394). I think your cameras are
allocating bandwidth with the IRM.</pre>
</blockquote>
No, the cameras don't do anything except send images.&nbsp; According to the
IIDC 1.3 standard published by the 1394 Trade Association, quote:<br>
<blockquote><i><b>3.1 Bus Management</b><br>
  <br>
[A] node on the IEEE 1394 bus, such as a computer, acts as the camera
controller. In order for the camera to perform any action, the camera
controller must access the camera control registers... <b>A camera </b>...<b>
is a passive device</b>. It initiates no actions of its own. The camera
is neither Isochronous manager capable nor full bus manager capable.
The camera is also not cycle master capable. ... In order for the
camera to perform any action, it must be connected to other IEEE 1394
nodes. At a minimum, there must be ... an Isochronous manager capable
node. In addition, there must be some node that is running application
software that implements the protocol described in this standard.<br>
  <br>
The <b>camera controller</b> is responsible for the following
activities related to camera operation:<br>
  </i>
  <ol>
    <li><i>...</i></li>
    <li><i>...</i></li>
    <li><i>Initialize the camera control registers for a desired video
mode, frame rate, etc.</i></li>
    <li><i><b>Allocate Isochronous resources needed by the camera</b>
(Isochronous channel number and bandwidth, as needed for the selected
video mode)</i></li>
    <li><i>...</i></li>
    <li><i>Instruct the camera to start sourcing Isochronous video data</i></li>
  </ol>
</blockquote>
End quote.<br>
<br>
Since the cameras don't allocate bandwidth, the only other possibility
is the "application software", i.e., my program, libraries and/or the
kernel drivers.&nbsp; In fact, I've seen bandwidth stuff in the driver
source (2.4.22).&nbsp; I've also seen a table-based translation of format,
mode and frame rate into "quadlets per packet", which appears to be
translated somewhere else into the bandwidth allocation units (time
slices of about 20 nanoseconds) used by the IRM.<br>
<br>
Hopefully someone on this list can shed some light on how (and where
exactly) this is done.<br>
<br>
Cheers,<br>
&nbsp;&nbsp;&nbsp; Irv Elshoff.<br>
</body>
</html>

--------------050603060706090807020308--




