Message-ID: <4555EE20.9070101@s5r6.in-berlin.de>
Date: Sat, 11 Nov 2006 16:37:04 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: PWLib: AVC video input module (Linux) uses deprecated functions
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: openh323@openh323.org
Cc: linux1394-devel@lists.sourceforge.net

Hi list,

here is just a quick note that PWLib's AV/C module for Linux (for
FireWire camcorders) uses some calls to libraw1394 which have been
deprecated for a long time. The respective requests are planned to be
removed from Linux' raw1394 kernel driver sometime early next year.

The DC video input module (for IIDC a.k.a. DCAM cameras, that is,
FireWire webcams and industrial cameras) is not affected, at least not
if the user specifies video1394 as input device. I am not entirely sure
what happens if raw1394 is used to capture the video stream. This
obviously depends on how libdc1394 interacts with raw1394.
-- 
Stefan Richter
-=====-=-==- =-== -=-==
http://arcgraph.de/sr/



