Message-ID: <3FAEA0C1.5070106@cs.tu-berlin.de>
From: obelix <obelix@cs.tu-berlin.de>
MIME-Version: 1.0
Subject: Re: Iso Bandwidth Management and Exterally Triggered Cameras
References: <3FAD22F8.9080102@wldelft.nl> <1068353224.18076.101.camel@kino.dennedy.org>
Content-Type: multipart/alternative;
 boundary="------------020007080405050602030808"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov  9 12:08:19 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--------------020007080405050602030808
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

hi,

>>I have a question about Linux1394 and multiple externally triggered 
>>digital video cameras.  I have 4-7 Sony DFW-X700s connected to a single 
>>Linux PC through a single FireWire host controller (interface card) that 
>>supports 8 isochronous receive contexts.   The cameras are synchronized 
>>by means of an external trigger that fires at one frame per second.  
>>Theoretically there is enough bandwidth for 20 cameras (on a 400 Mb/s 
>>bus).  Unfortunately, I can only get three going simultaneously.
>>    
>>
is your power supply sufficient for all these devices ??
... try to supply your 1394 interface card with external power.
(not all cards have a separate power connector)

did you try grabbing images at lower resolution (640x480) ?

have a nice day
fritz




--------------020007080405050602030808
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
<head>
  <title></title>
</head>
<body>
hi,
<blockquote type="cite"
 cite="mid1068353224.18076.101.camel@kino.dennedy.org">
  <blockquote type="cite">
    <pre wrap="">I have a question about Linux1394 and multiple externally triggered 
digital video cameras.  I have 4-7 Sony DFW-X700s connected to a single 
Linux PC through a single FireWire host controller (interface card) that 
supports 8 isochronous receive contexts.   The cameras are synchronized 
by means of an external trigger that fires at one frame per second.  
Theoretically there is enough bandwidth for 20 cameras (on a 400 Mb/s 
bus).  Unfortunately, I can only get three going simultaneously.
    </pre>
  </blockquote>
  <pre wrap=""><!----></pre>
</blockquote>
is your power supply sufficient for all these devices ??<br>
... try to supply your 1394 interface card with external power. <br>
(not all cards have a separate power connector)<br>
<br>
did you try grabbing images at lower resolution (640x480) ? <br>
<br>
have a nice day<br>
fritz<br>
<br>
<br>
<br>
</body>
</html>

--------------020007080405050602030808--




