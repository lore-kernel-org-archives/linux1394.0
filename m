Subject: [Fwd: [libdc1394-devel] video1394 docs? / raw1394 at 800Mbs mods]
From: Damien Douxchamps <ddouxcha@is.naist.jp>
Message-Id: <1117762598.2451.8.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun  2 18:39:22 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux 1394 development list <linux1394-devel@lists.sourceforge.net>
Cc: David.Carr@ni.com

Hi David,

Another forward to the linux1394-devel list ;-)

I don't know much about the kernel guts, hence these missing definitions
are very strange to me...

Damien

-------- Forwarded Message --------
From: David.Carr@ni.com
To: libdc1394-devel@lists.sourceforge.net
Subject: [libdc1394-devel] video1394 docs? / raw1394 at 800Mbs mods
Date: Wed, 1 Jun 2005 10:05:00 -0500

Does anyone know where to find documentation on the video1394
interface?  I've looked at the headers/source in the kernel but thats
rough going without much background in how the driver is designed.   

I'm trying to put together a simple program to send ISO DCAM video
frames over the wire at the max 1394b ISO rate (640Mbps).  Basically,
anything that sends iso data using libraw1394 or the video1394 driver is
interesting.  So far I've only seen sendiso.c in libraw1394, is there
any other documentation (video1394) or further example code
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

  /* The dma mode when receiving iso data. Must be supported by chipset
*/ 
-- 
  _    Damien 'Takahara' Douxchamps, PhD
 ('-   Post-doctoral investigator
 //\   Image Processing Group, Nara Institute of Science and Technology
 V_/_  http://chihara.aist-nara.ac.jp/





