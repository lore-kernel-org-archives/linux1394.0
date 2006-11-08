Message-ID: <4551ECE4.2050003@s5r6.in-berlin.de>
Date: Wed, 08 Nov 2006 15:42:44 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: old-style isochronous interfaces of raw1394 and ohci1394
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Dan Dennedy <dan@dennedy.org>

Quote from linux/Documentation/feature-removal-schedule.txt:
> What:	raw1394: requests of type RAW1394_REQ_ISO_SEND, RAW1394_REQ_ISO_LISTEN
> When:	November 2006
> Why:	Deprecated in favour of the new ioctl-based rawiso interface, which is
> 	more efficient.  You should really be using libraw1394 for raw1394
> 	access anyway.
> Who:	Jody McIntyre <scjody@modernduck.com>

Questions:
 - Is it necessary to delay this once more?
 - If yes, until when? And should it be "Who: Dan Dennedy" then?
 - Does pcilynx support the rawiso interface?
 - How do dv1394 and video1394 deal with ohci1394? Are they using
   rawiso or am I beyond optimistic? In other words, are there
   possibilities to yank duplicate functionality out of ohci1394?
-- 
Stefan Richter
-=====-=-==- =-== -=---
http://arcgraph.de/sr/



