Message-ID: <3FAE70D0.1060908@wldelft.nl>
From: Irv Elshoff <Irv.Elshoff@wldelft.nl>
MIME-Version: 1.0
Subject: Re: Iso Bandwidth Management and Exterally Triggered Cameras
References: <3FAD22F8.9080102@wldelft.nl> <1068353224.18076.101.camel@kino.dennedy.org> <3FAE6DAC.3040700@wldelft.nl>
In-Reply-To: <3FAE6DAC.3040700@wldelft.nl>
Content-Type: multipart/alternative;
 boundary="------------090603080508030401020502"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov  9 08:52:15 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------090603080508030401020502
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Irv Elshoff wrote:

>
>> AFAIK, the Linux1394 drivers, libraw1394, and libdc1394 are NOT 
>> allocating any bandwidth.
>
> I think you're wrong.  See below.

Whoops, you're right.  I misread "allocating" for "requesting".  The IRM 
always does the actual allocation; the Linux drivers and libs do the 
requesting.  Sorry for any confusion.

Cheers,
    Irv.


--------------090603080508030401020502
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
Irv Elshoff wrote:<br>
<blockquote type="cite" cite="mid3FAE6DAC.3040700@wldelft.nl">
  <meta http-equiv="Content-Type" content="text/html;">
  <title></title>
  <br>
  <blockquote type="cite"
 cite="mid1068353224.18076.101.camel@kino.dennedy.org">AFAIK, the
Linux1394 drivers, libraw1394, and libdc1394 are NOT allocating any
bandwidth.</blockquote>
I think you're wrong.&nbsp; See below.</blockquote>
Whoops, you're right.&nbsp; I misread "allocating" for "requesting".&nbsp; The
IRM always does the actual allocation; the Linux drivers and libs do
the requesting.&nbsp; Sorry for any confusion.<br>
<br>
Cheers,<br>
&nbsp;&nbsp;&nbsp; Irv.<br>
<br>
</body>
</html>

--------------090603080508030401020502--




