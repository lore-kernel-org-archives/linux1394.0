Message-ID: <3FAFD506.9040508@wldelft.nl>
From: Irv Elshoff <Irv.Elshoff@wldelft.nl>
MIME-Version: 1.0
Subject: Re: Iso Bandwidth Management and Exterally Triggered Cameras
References: <OF09287DA0.5D2D1913-ONC1256DDA.005C8CF4-C1256DDA.005CC4DC@gom.com>
In-Reply-To: <OF09287DA0.5D2D1913-ONC1256DDA.005C8CF4-C1256DDA.005CC4DC@gom.com>
Content-Type: multipart/alternative;
 boundary="------------050401000104090405020308"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 10 10:12:09 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: T.Evers@gom.com, linux1394 devel <linux1394-devel@lists.sourceforge.net>
Cc: Dan Dennedy <dan@dennedy.org>

This is a multi-part message in MIME format.
--------------050401000104090405020308
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Hi Tim,

>I'd recommend to set the Sony Cams to Format_7 and set the iso_packet_size 
>corresponding to the desired framerate. 
>
Ah, this is a useful tip.  Thanks!

>imho this is also recomended in 
>the sony manual, at least with basler this is the way to go
>
I have no idea what "basler" means.

My Sony manual is titled "DFW-SX900 DFW-X700 Technical Manual version 
1.0 (English)", and is rather cryptic on certain crucial issues.  (I can 
send it to those interested.)  Quote, page 19:

    When the screen size needs to be set to the full size (DFW-SX900:
    SXGA, DFW-X700: XGA), data volume and system load can be decreased
    by setting the required screen size using the partial scan mode
    (Format_7).

Thanks to your comment this takes on a new meaning, as does the remark 
on page 37:

    The range of isochronous transmission is determined by the packet size.

I guess they mean "rate" (thus bandwidth) instead of "range".

Packet size seems to be directly related to bandwidth without the need 
for a packets-per-second concept.  Is this related to the definition of 
"bandwidth allocation unit" being pinned to the not-yet-realized 1600 
Mb/s bus speed?

Dan Dennedy's comments - in a nutshell: the Linux drivers and libraries 
neither request nor allocate bandwidth; correct me if I'm wrong - make 
more sense now. I definitely need to dig deeper into the 1394 standard 
for full comprehension, and would welcome any insight from 1394 guru's.

In general, "manual" bandwidth allocation for triggered cameras seems 
like an area frought with detailed technicalities, obscurity among 
related concepts and a bleeding-edge feeling, at least on my part :-).  
Once I understand what's going on - with the kind help of all those that 
participate in this discussion - I'd like to write a topic page for the 
linux1394.org website on Bandwidth Management for Externally Triggered 
Cameras (sorry for spelling error in the Subject).

Cheers,
    Irv.


--------------050401000104090405020308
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
Hi Tim,<br>
<blockquote type="cite"
 cite="midOF09287DA0.5D2D1913-ONC1256DDA.005C8CF4-C1256DDA.005CC4DC@gom.com">
  <pre wrap="">I'd recommend to set the Sony Cams to Format_7 and set the iso_packet_size 
corresponding to the desired framerate. </pre>
</blockquote>
Ah, this is a useful tip.&nbsp; Thanks! <br>
<blockquote type="cite"
 cite="midOF09287DA0.5D2D1913-ONC1256DDA.005C8CF4-C1256DDA.005CC4DC@gom.com">
  <pre wrap="">imho this is also recomended in 
the sony manual, at least with basler this is the way to go</pre>
</blockquote>
I have no idea what "basler" means.<br>
<br>
My Sony manual is titled "DFW-SX900 DFW-X700 Technical Manual version
1.0 (English)", and is rather cryptic on certain crucial issues.&nbsp; (I
can send it to those interested.)&nbsp; Quote, page 19:<br>
<blockquote><i>When the screen size needs to be set to the full size
(DFW-SX900: SXGA, DFW-X700: XGA), data volume and system load can be
decreased by setting the required screen size using the partial scan
mode (Format_7).</i><br>
</blockquote>
Thanks to your comment this takes on a new meaning, as does the remark
on page 37:<br>
<blockquote><i>The range of isochronous transmission is determined by
the packet size.</i><br>
</blockquote>
I guess they mean "rate" (thus bandwidth) instead of "range".<br>
<br>
Packet size seems to be directly related to bandwidth without the need
for a packets-per-second concept.&nbsp; Is this related to the definition of
"bandwidth allocation unit" being pinned to the not-yet-realized 1600
Mb/s bus speed?<br>
<br>
Dan Dennedy's comments - in a nutshell: the Linux drivers and libraries
neither request nor allocate bandwidth; correct me if I'm wrong - make
more sense now. I definitely need to dig deeper into the 1394 standard
for full comprehension, and would welcome any insight from 1394 guru's.<br>
<br>
In general, "manual" bandwidth allocation for triggered cameras seems
like an area frought with detailed technicalities, obscurity among
related concepts and a bleeding-edge feeling, at least on my part :-).&nbsp;
Once I understand what's going on - with the kind help of all those
that participate in this discussion - I'd like to write a topic page
for the linux1394.org website on Bandwidth Management for Externally
Triggered Cameras (sorry for spelling error in the Subject).<br>
<br>
Cheers,<br>
&nbsp;&nbsp;&nbsp; Irv.<br>
<br>
</body>
</html>

--------------050401000104090405020308--




