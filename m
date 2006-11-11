Message-ID: <4556408A.8070004@s5r6.in-berlin.de>
Date: Sat, 11 Nov 2006 22:28:42 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: old-style isochronous interfaces of raw1394 and ohci1394
References: <4551ECE4.2050003@s5r6.in-berlin.de>
	<1163048592.7847.16.camel@pisces.mit.edu>
	<200611092127.25974.dan@dennedy.org>
In-Reply-To: <200611092127.25974.dan@dennedy.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

>>> Quote from linux/Documentation/feature-removal-schedule.txt:
>>>> What:	raw1394: requests of type RAW1394_REQ_ISO_SEND,
>>>> RAW1394_REQ_ISO_LISTEN When:	November 2006
>>>> Why:	Deprecated in favour of the new ioctl-based rawiso interface,
>>>> which is more efficient.  You should really be using libraw1394 for
>>>> raw1394 access anyway.

I just remembered one tiny show stopper: We still need to implement
compat_ioctls for raw1394 in order to support 32bit userland on 64bit
kernel. (bugzilla bug 4779)
-- 
Stefan Richter
-=====-=-==- =-== -=-==
http://arcgraph.de/sr/



