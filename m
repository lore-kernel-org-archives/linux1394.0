Message-ID: <3FAFA5FF.5060706@wldelft.nl>
From: Irv Elshoff <Irv.Elshoff@wldelft.nl>
MIME-Version: 1.0
Subject: Re: Iso Bandwidth Management and Exterally Triggered Cameras
References: <3FAD22F8.9080102@wldelft.nl>	 <1068353224.18076.101.camel@kino.dennedy.org> <3FAE6DAC.3040700@wldelft.nl> <1068420318.18076.120.camel@kino.dennedy.org>
In-Reply-To: <1068420318.18076.120.camel@kino.dennedy.org>
Content-Type: multipart/alternative;
 boundary="------------090605000306050605000704"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 10 06:52:12 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------090605000306050605000704
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Hi Dan,

>As one of the developers, I can assure you ... None of
>the Linux 1394 drivers, libraw1394, or libdc1394 is allocating
>bandwidth.
>
I meant "requesting"  Sorry.

>>>How are you observing this?
>>>      
>>>
>>I can only run three cameras at 400 Mb/s and one at 200 Mb/s.
>>    
>>
>Not a very meaningful observation.
>
Let me be a bit more specific.  One camera at 1024x768 YUV422 pixels at 
7.5 frames per second is 90 Mb/s.  Three cameras "fit" in the 320 Mb/s 
available for iso transmission on an S400 bus, with 50 Mb/s left over, 
which is not enough for a fourth camera.

If I put a fiber-optic bridge that can only do 200 Mb/s between the 
computer and the hub (to which the cameras are connected), I can only do 
iso from one camera.  These seems reasonable since there is now only 160 
Mb/s available, and two cameras would require 180 Mb/s.

If I try to start iso transmission on one more camera than there's 
bandwidth for, the 1394 system "fails" and all of the other running iso 
transmissions stop.

The problem is, I don't need the bandwidth that goes with 7.5 fps, but I 
seem to be paying for it.

>Yes, because linux1394 is an IRM, so it has code to handle transactions
>on these registers. However, it does not do any allocation automatically
>when isochronous activity is started.
>
Without getting into semantic hair-splitting about "allocating" versus 
"requesting", who is actually asking for bandwidth?  I assume somewhere, 
somebody is.

>>I've also seen a table-based translation of format, mode and frame
>>rate into "quadlets per packet", which appears to be translated
>>    
>>
>Yes, in libdc1394.
>
What's this for if it has nothing to do with bandwidth?

>>somewhere else into the bandwidth allocation units (time slices of
>>about 20 nanoseconds) used by the IRM.
>>    
>>
>No, this does not exist.
>
Oh, this surprises me.  I guess I don't understand 1394 as well as I 
thought I did.

>Some of my DV/Analog converters/cameras were allocating bandwidth
>even though they were not actively transmitting or not releasing
>bandwidth properly or something, which was causing me problems because
>bandwidth runs out quickly. 
>
I'm using IIDC 1.3 compliant cameras.  They're not allowed to allocate 
(or even request) bandwidth.

>What application that uses libdc1394 are you using? Maybe it is the
>culprit.
>
Who me, a culprit?  I've written my own application on top of 
libdc1394.  Here's the list of calls I make, in order:

   1. dc1394_create_handle
   2. dc1394_get_camera_nodes
   3. dc1394_get_camera_info
   4. dc1394_init_camera
   5. dc1394_dma_setup_capture
   6. A number of feature-related calls to set gain, shutter, etc.
   7. dc1394_set_trigger_mode
   8. dc1394_set_trigger_on_off (to "on")
   9. dc1394_start_iso_transmission

The only call that has any potential relationship to bandwidth is 
dc1394_dma_setup_capture, in which I can specify the frame rate using 
one of the predefined values (60 .. 1.875 fps encoded as 37 .. 32).  The 
Sony DFW-X700 supports only 15 and 7.5 fps, so I would get an error if I 
called dc1394_dma_setup_capture with a lower frame rate (e.g., to 
"trick" the system).

I see that the library also provides a dc1394_set_video_framerate 
function, but this too uses the set of predefined values mandated by the 
IIDC 1.3 standard.

I presume these frame rates are used for two purposes:

    * To tell the camera at what frame rate to run (by writing the value
      into one of its control registers);
    * To determine how much bandwidth is needed for the iso channel that
      will be used to transport the captured image data.

My point (question) is I think these purposes need to be split.

Cheers,
    Irv.

--------------090605000306050605000704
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
Hi Dan,<br>
<blockquote type="cite"
 cite="mid1068420318.18076.120.camel@kino.dennedy.org">
  <pre wrap="">As one of the developers, I can assure you ... None of
the Linux 1394 drivers, libraw1394, or libdc1394 is allocating
bandwidth.</pre>
</blockquote>
I meant "requesting"&nbsp; Sorry.<br>
<blockquote type="cite"
 cite="mid1068420318.18076.120.camel@kino.dennedy.org">
  <blockquote type="cite">
    <blockquote type="cite">
      <pre wrap="">How are you observing this?
      </pre>
    </blockquote>
    <pre wrap="">I can only run three cameras at 400 Mb/s and one at 200 Mb/s.
    </pre>
  </blockquote>
  <pre wrap=""><!---->Not a very meaningful observation.</pre>
</blockquote>
Let me be a bit more specific.&nbsp; One camera at 1024x768 YUV422 pixels at
7.5 frames per second is 90 Mb/s.&nbsp; Three cameras "fit" in the 320 Mb/s
available for iso transmission on an S400 bus, with 50 Mb/s left over,
which is not enough for a fourth camera.<br>
<br>
If I put a fiber-optic bridge that can only do 200 Mb/s between the
computer and the hub (to which the cameras are connected), I can only
do iso from one camera.&nbsp; These seems reasonable since there is now only
160 Mb/s available, and two cameras would require 180 Mb/s.<br>
<br>
If I try to start iso transmission on one more camera than there's
bandwidth for, the 1394 system "fails" and all of the other running iso
transmissions stop.<br>
<br>
The problem is, I don't need the bandwidth that goes with 7.5 fps, but
I seem to be paying for it.<br>
<blockquote type="cite"
 cite="mid1068420318.18076.120.camel@kino.dennedy.org">
  <pre wrap="">Yes, because linux1394 is an IRM, so it has code to handle transactions
on these registers. However, it does not do any allocation automatically
when isochronous activity is started.</pre>
</blockquote>
Without getting into semantic hair-splitting about "allocating" versus
"requesting", who is actually asking for bandwidth?&nbsp; I assume
somewhere, somebody is.<br>
<blockquote type="cite"
 cite="mid1068420318.18076.120.camel@kino.dennedy.org">
  <blockquote type="cite">
    <pre wrap="">I've also seen a table-based translation of format, mode and frame
rate into "quadlets per packet", which appears to be translated
    </pre>
  </blockquote>
  <pre wrap=""><!---->Yes, in libdc1394.</pre>
</blockquote>
What's this for if it has nothing to do with bandwidth?<br>
<blockquote type="cite"
 cite="mid1068420318.18076.120.camel@kino.dennedy.org">
  <blockquote type="cite">
    <pre wrap="">somewhere else into the bandwidth allocation units (time slices of
about 20 nanoseconds) used by the IRM.
    </pre>
  </blockquote>
  <pre wrap=""><!---->No, this does not exist.</pre>
</blockquote>
Oh, this surprises me.&nbsp; I guess I don't understand 1394 as well as I
thought I did.<br>
<blockquote type="cite"
 cite="mid1068420318.18076.120.camel@kino.dennedy.org">
  <pre wrap="">Some of my DV/Analog converters/cameras were allocating bandwidth
even though they were not actively transmitting or not releasing
bandwidth properly or something, which was causing me problems because
bandwidth runs out quickly. </pre>
</blockquote>
I'm using IIDC 1.3 compliant cameras.&nbsp; They're not allowed to allocate
(or even request) bandwidth.<br>
<blockquote type="cite"
 cite="mid1068420318.18076.120.camel@kino.dennedy.org">
  <pre wrap="">What application that uses libdc1394 are you using? Maybe it is the
culprit.</pre>
</blockquote>
Who me, a culprit?&nbsp; I've written my own application on top of
libdc1394.&nbsp; Here's the list of calls I make, in order:<br>
<ol>
  <li>dc1394_create_handle</li>
  <li>dc1394_get_camera_nodes<br>
  </li>
  <li>dc1394_get_camera_info<br>
  </li>
  <li>dc1394_init_camera</li>
  <li>dc1394_dma_setup_capture</li>
  <li>A number of feature-related calls to set gain, shutter, etc.</li>
  <li>dc1394_set_trigger_mode</li>
  <li>dc1394_set_trigger_on_off (to "on")</li>
  <li>dc1394_start_iso_transmission<br>
  </li>
</ol>
The only call that has any potential relationship to bandwidth is
dc1394_dma_setup_capture, in which I can specify the frame rate using
one of the predefined values (60 .. 1.875 fps encoded as 37 .. 32).&nbsp;
The Sony DFW-X700 supports only 15 and 7.5 fps, so I would get an error
if I called dc1394_dma_setup_capture with a lower frame rate (e.g., to
"trick" the system).<br>
<br>
I see that the library also provides a dc1394_set_video_framerate
function, but this too uses the set of predefined values mandated by
the IIDC 1.3 standard.<br>
<br>
I presume these frame rates are used for two purposes:<br>
<ul>
  <li>To tell the camera at what frame rate to run (by writing the
value into one of its control registers);</li>
  <li>To determine how much bandwidth is needed for the iso channel
that will be used to transport the captured image data.</li>
</ul>
My point (question) is I think these purposes need to be split.<br>
<br>
Cheers,<br>
&nbsp;&nbsp;&nbsp; Irv.<br>
</body>
</html>

--------------090605000306050605000704--




