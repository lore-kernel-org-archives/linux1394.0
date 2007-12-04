Message-ID: <4755C9F7.6090700@s5r6.in-berlin.de>
Date: Tue, 04 Dec 2007 22:43:19 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Iso Receive support (juju), v3
References: <47544E40.6060004@redhat.com> <4754741F.50505@s5r6.in-berlin.de>
In-Reply-To: <4754741F.50505@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Now I also tested coriander from CVS with libdc1394 from SVN.  The
camera, an Unibrain Fire-i, is detected and can be controlled on all
hosts, according to the status LED of the camera.  But
  - x86-64 + FW323 (OHCI 1.0),
  - i586 + VT6307 (OHCI 1.1),
  - i586 + VT6306 (OHCI 1.0),
  - i586 + NEC (OHCI 1.0)
don't receive any frames.  No error messages from coriander.

Only i586 + TSB82AA2 (OHCI 1.1) works.  The display window comes up, and
I can change sharpness and so on in the live video display.  A minor
quirk though is that coriander displays a framerate of 0.000 all the time.

As a side note, I did one test with i586 + VT6307 with the old driver
stack, and coriander worked well and displayed a proper framerate.  Then
I did the tests with Juju.  After that I wanted to test the other cards
with the old drivers again on the i586 box.  But no matter which card I
chose, I always got

> Error: camera is already streaming, aborting ISO channel allocation...
>   Perhaps it is in use by another application or a previous session was
>   not cleaned up properly.
> libdc1394 error in platform_capture_setup (capture.c, line 295): (null)
> Failed to setup capture. Error code -1

as soon as I depressed the Receive button.  Neither replugging the
camera nor reloading the 1394 drivers didn't help.
-- 
Stefan Richter
-=====-=-=== ==-- --=--
http://arcgraph.de/sr/



