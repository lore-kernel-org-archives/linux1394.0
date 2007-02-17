Message-ID: <45D6DA9E.1040101@s5r6.in-berlin.de>
Date: Sat, 17 Feb 2007 11:36:14 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ohci1394: Howto getting isochronous receive to work with 1394b
	(fw800)?
References: <45D46B1D.6020003@jenoptik.com>	<45D485B8.7000704@s5r6.in-berlin.de>
	<45D5D050.3000901@jenoptik.com>
In-Reply-To: <45D5D050.3000901@jenoptik.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christian Steineck <christian.steineck@jenoptik.com>
Cc: linux1394-devel@lists.sourceforge.net

Christian Steineck wrote:
>> The reason is AFAIU "merely" due to simplified buffer handling in
>> ohci1394. Maybe video1394, dv1394, and/or raw1394 rely on this
>> assumption too but I haven't checked.
>>   
> raw1394 relies on this definitly

The question is whether raw1394 has own buffer handling which is tuned
to packets never crossing page boundaries. It certainly doesn't prevent
software or senders to generate bigger packets, but that doesn't mean
that a fix has to touch more than ohci1394.

eth1394 and sbp2 for example were affected by that bug too but only
because they allowed the application layer to use bigger packets. At the
moment they have limiters for the packet size to work around this bug.
But we don't need to fix any buffer handling in eth1394 and sbp2.

...
> It would also be helpful to get some links or anything regarding dma
> programming in kernelspace (i've already found something here and
> there but nothing which describes these "dma programs").

First read the OHCI specification. It is gratis available from Intel and
Microsoft websites. There is a link at www.linux1394.org.
-- 
Stefan Richter
-=====-=-=== --=- =---=
http://arcgraph.de/sr/



