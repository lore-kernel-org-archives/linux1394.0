Message-ID: <496648EC.3060806@s5r6.in-berlin.de>
Date: Thu, 08 Jan 2009 19:41:48 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 05/11] firewire: cdev: add ioctls for isochronous resource
	management
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de>	
	<tkrat.c425621dbf524825@s5r6.in-berlin.de>
	<1231404355.18613.68.camel@localhost.localdomain>
	<4965D58E.1050606@s5r6.in-berlin.de>
In-Reply-To: <4965D58E.1050606@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dcm@acm.org
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

I wrote:
> I still need to test the new ioctls here, and the change from
> a client resource list to a client resource IDR deserves longer
> stress-testing as well.  (So far I did my tests on 2.6.28-rc9 SMP i586
> and 2.6.28 SMP x86-64.)

I tested with a small client now which does nothing more than one
ioctl(), then read() the subsequent events.

Didn't crash yet, can allocate channels and/or bandwidth (with or
without automation), auto-reallocation works, deallocation of bandwidth
works (both automated or manually).  But deallocation of a channel does
not work (both automated or manually):  Channels_Available is not
successfully modified to switch the respective channel bit back on.
-- 
Stefan Richter
-=====-==--= ---= -=---
http://arcgraph.de/sr/



