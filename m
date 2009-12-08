Message-ID: <4B1EB04F.90004@s5r6.in-berlin.de>
Date: Tue, 08 Dec 2009 21:00:15 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: libraw1394 update
References: <4B0196FD.9040402@s5r6.in-berlin.de>
	<4B181794.4050004@s5r6.in-berlin.de>
	<tkrat.0f6028f1876a4b6b@s5r6.in-berlin.de>
	<4B1BEC65.7000801@s5r6.in-berlin.de>
In-Reply-To: <4B1BEC65.7000801@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>, Dan Dennedy <dan@dennedy.org>

Stefan Richter wrote:
>   - There is a discussion on ffado-devel about
>     raw1394_read_cycle_timer().  FFADO gets irritated when the system
>     clock is being reset; hence the monotonic system clock should be
>     provided in local_time instead.
> 
> http://subversion.ffado.org/ticket/242
> http://sourceforge.net/mailarchive/message.php?msg_name=4B1572B4.4070105%40joow.be
> 
> I will carry this issue over to linux1394-devel once FFADO's
> requirements are fully clear (to me).

Pieter Palmers instructed me that the interface should either be like
the current one but access CLOCK_MONOTONIC, or allows the application
program to specify a clock like the clock_gettime() syscall does.

Of course this needs to be an extension (to kernel and library) rather
than a replacement of the current interface for two reasons:  Although
now other user of libraw1394's raw1394_read_cycle_timer() is known
besides FFADO, libdc1394 uses firewire-core's respective ioctl already.
And existing raw1394_read_cycle_timer() users, regardless if they are
one or several, need to know which clock they will get.

Next (but not before I recovered from a flu) I like to check whether
kernel drivers can access the whole range of posix timers as easily as
the syscall can.  So far I am under the impression that drivers can
access just CLOCK_REALTIME, CLOCK_MONOTONIC, CLOCK_MONOTONIC_RAW.
-- 
Stefan Richter
-=====-==--= ==-- -=---
http://arcgraph.de/sr/



