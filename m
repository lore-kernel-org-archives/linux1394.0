Message-ID: <5543AF3B.40302@amlie.name>
Date: Fri, 01 May 2015 18:52:11 +0200
From: Kristian Amlie <kristian@amlie.name>
MIME-Version: 1.0
Subject: Weird FireWire stream state before raw1394_iso_stop
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hey, I have recently done some work on the FFADO project, and I have
come across a peculiar situation where I am not sure if it's a bug in
the driver or the hardware, or whether it is in fact a bug at all.

What's happening is that FFADO is starting an audio stream using
raw1394_iso_recv_start() and raw1394_iso_xmit_start() and then iterating
normally using raw1394_loop_iterate(). This is all running in realtime,
but at some point I miss the deadline and raw1394_loop_iterate() is
called too late. Normally, what happens under these circumstances is
that FFADO keeps calling raw1394_loop_iterate() in a dry running loop,
leaving out any work, until the stream is stable again and then resuming.

However, on my hardware raw1394_loop_iterate() will sometimes (about 20%
of the time or so) never call its handler again, which means that the
whole loop stops. I have worked around it in FFADO by explicitly calling
both raw1394_iso_stop() and then calling raw1394_iso_recv/xmit_start()
afterwards, which solves the problem.

The question is whether I'm solving the problem in the proper place. Is
this expected behavior of the FireWire stack or could there be a bug here?

The controller in question is a Ricoh R5C832. The audio device is an
Edirol FA-101, but I doubt it's related to that one since it works
perfectly on a different computer with the same software setup.

-- 
Kristian



