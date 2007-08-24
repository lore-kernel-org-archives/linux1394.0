Date: Fri, 24 Aug 2007 07:55:38 -0700
From: Andrew Burgess <aab@cichlid.com>
Message-Id: <200708241455.l7OEtc44013780@cichlid.com>
Subject: Re: raw1394_read questions
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

>I'm using raw1394_read and can successfully read memory but only up to 
>2116 bytes, after this, even using 2117 bytes, an error code of -1102 
>(timeout) returns. and now once this timeout has occurred once I can no 
>longer perform any reads, I need to disconnect and reconnect the cable 
>to successfully perform reads of up to 2116 bytes.

I have no idea about your problem but I did notice that rmmod/modprobe
the drivers will sometimes straighten things out. Save you from getting
out of your chair :-)

I use this (part of a Makefile):

rmmod:
	rmmod raw1394 ohci1394 ieee1394 || true

insmod:
	modprobe -v ohci1394
	modprobe -v ieee1394
	modprobe -v raw1394




