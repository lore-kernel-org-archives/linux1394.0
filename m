Subject: video1394 docs? / raw1394 at 800Mbs mods
MIME-Version: 1.0
Message-ID: <OF971C3303.FC196400-ON86257013.005351E1-86257013.0053617D@natinst.com>
From: David.Carr@ni.com
Content-Type: multipart/alternative; boundary="=_alternative 0053617886257013_="
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun  1 08:12:00 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multipart message in MIME format.
--=_alternative 0053617886257013_=
Content-Type: text/plain; charset="US-ASCII"

Does anyone know where to find documentation on the video1394 interface? 
I've looked at the headers/source in the kernel but thats rough going 
without much background in how the driver is designed. 

I'm trying to put together a simple program to send ISO DCAM video frames 
over the wire at the max 1394b ISO rate (640Mbps).  Basically, anything 
that sends iso data using libraw1394 or the video1394 driver is 
interesting.  So far I've only seen sendiso.c in libraw1394, is there any 
other documentation (video1394) or further example code 
(libraw/video1394)?

As far as I can tell raw1394 didn't support 800Mbps so I made the 
following changes.  I haven't had a chance to test them yet but maybe 
someone has something to say about whether or not this will work.

Thanks,
David Carr

diff -cr trunk/src/ieee1394.h libraw1394-cvs/src/ieee1394.h
*** trunk/src/ieee1394.h        Wed Nov 22 17:12:56 2000
--- libraw1394-cvs/src/ieee1394.h       Tue May 31 20:59:16 2005
***************
*** 18,23 ****
--- 18,26 ----
  #define L1394_SPEED_100                0x0
  #define L1394_SPEED_200                0x1
  #define L1394_SPEED_400                0x2
+ #define L1394_SPEED_800                0x3
+ #define L1394_SPEED_1600               0x4
+ #define L1394_SPEED_3200               0x5

  #define L1394_SELFID_PWRCL_NO_POWER    0x0
  #define L1394_SELFID_PWRCL_PROVIDE_15W 0x1
diff -cr trunk/src/raw1394.h libraw1394-cvs/src/raw1394.h
*** trunk/src/raw1394.h Wed Feb 16 10:54:58 2005
--- libraw1394-cvs/src/raw1394.h        Tue May 31 20:58:21 2005
***************
*** 80,85 ****
--- 80,88 ----
        RAW1394_ISO_SPEED_100 = 0,
        RAW1394_ISO_SPEED_200 = 1,
        RAW1394_ISO_SPEED_400 = 2,
+       RAW1394_ISO_SPEED_800 = 3,
+       RAW1394_ISO_SPEED_1600 = 4,
+       RAW1394_ISO_SPEED_3200 = 5,
  };

  /* The dma mode when receiving iso data. Must be supported by chipset */

--=_alternative 0053617886257013_=
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"


<br><font size=2 face="sans-serif">Does anyone know where to find documentation
on the video1394 interface? &nbsp;I've looked at the headers/source in
the kernel but thats rough going without much background in how the driver
is designed. &nbsp;</font>
<br>
<br><font size=2 face="sans-serif">I'm trying to put together a simple
program to send ISO DCAM video frames over the wire at the max 1394b ISO
rate (640Mbps). &nbsp;Basically, anything that sends iso data using libraw1394
or the video1394 driver is interesting. &nbsp;So far I've only seen sendiso.c
in libraw1394, is there any other documentation (video1394) or further
example code (libraw/video1394)?</font>
<br>
<br><font size=2 face="sans-serif">As far as I can tell raw1394 didn't
support 800Mbps so I made the following changes. &nbsp;I haven't had a
chance to test them yet but maybe someone has something to say about whether
or not this will work.</font>
<br>
<br><font size=2 face="sans-serif">Thanks,</font>
<br><font size=2 face="sans-serif">David Carr</font>
<br>
<br><font size=2 face="sans-serif">diff -cr trunk/src/ieee1394.h libraw1394-cvs/src/ieee1394.h</font>
<br><font size=2 face="sans-serif">*** trunk/src/ieee1394.h &nbsp; &nbsp;
&nbsp; &nbsp;Wed Nov 22 17:12:56 2000</font>
<br><font size=2 face="sans-serif">--- libraw1394-cvs/src/ieee1394.h &nbsp;
&nbsp; &nbsp; Tue May 31 20:59:16 2005</font>
<br><font size=2 face="sans-serif">***************</font>
<br><font size=2 face="sans-serif">*** 18,23 ****</font>
<br><font size=2 face="sans-serif">--- 18,26 ----</font>
<br><font size=2 face="sans-serif">&nbsp; #define L1394_SPEED_100 &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;0x0</font>
<br><font size=2 face="sans-serif">&nbsp; #define L1394_SPEED_200 &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;0x1</font>
<br><font size=2 face="sans-serif">&nbsp; #define L1394_SPEED_400 &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;0x2</font>
<br><font size=2 face="sans-serif">+ #define L1394_SPEED_800 &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;0x3</font>
<br><font size=2 face="sans-serif">+ #define L1394_SPEED_1600 &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; 0x4</font>
<br><font size=2 face="sans-serif">+ #define L1394_SPEED_3200 &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; 0x5</font>
<br>
<br><font size=2 face="sans-serif">&nbsp; #define L1394_SELFID_PWRCL_NO_POWER
&nbsp; &nbsp;0x0</font>
<br><font size=2 face="sans-serif">&nbsp; #define L1394_SELFID_PWRCL_PROVIDE_15W
0x1</font>
<br><font size=2 face="sans-serif">diff -cr trunk/src/raw1394.h libraw1394-cvs/src/raw1394.h</font>
<br><font size=2 face="sans-serif">*** trunk/src/raw1394.h Wed Feb 16 10:54:58
2005</font>
<br><font size=2 face="sans-serif">--- libraw1394-cvs/src/raw1394.h &nbsp;
&nbsp; &nbsp; &nbsp;Tue May 31 20:58:21 2005</font>
<br><font size=2 face="sans-serif">***************</font>
<br><font size=2 face="sans-serif">*** 80,85 ****</font>
<br><font size=2 face="sans-serif">--- 80,88 ----</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; RAW1394_ISO_SPEED_100
= 0,</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; RAW1394_ISO_SPEED_200
= 1,</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; RAW1394_ISO_SPEED_400
= 2,</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; RAW1394_ISO_SPEED_800
= 3,</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; RAW1394_ISO_SPEED_1600
= 4,</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; RAW1394_ISO_SPEED_3200
= 5,</font>
<br><font size=2 face="sans-serif">&nbsp; };</font>
<br>
<br><font size=2 face="sans-serif">&nbsp; /* The dma mode when receiving
iso data. Must be supported by chipset */</font>
<br>
--=_alternative 0053617886257013_=--



