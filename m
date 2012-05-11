Date: Fri, 11 May 2012 20:44:34 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: libraw1394 plans
Message-ID: <20120511204434.0988645b@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jonathan Woithe <jwoithe@just42.net>

Hi all,

at the moment I would like to proceed with libraw1394 like this:

1. Add a copy of linux/firewire-{constants,cdev}.h to the libraw1394
sources in order to ensure that all features which a particular libraw1394
version supports are actually built, rather than silently disabled at
build time if older kernel headers are present.

2. Release libraw1394 v2.0.9.

3. Add an API to add a descriptor to the local Config ROM:
http://thread.gmane.org/gmane.linux.kernel.firewire.devel/14878/focus=14881

  - Do we want the remove-descriptor counterpart too, or would
    applications be satisfied with exit() or raw1394_destroy_handle() to
    do so?

4. Add an API which does the same as raw1394_read_cycle_timer() but lets
the user select a clock other than CLOCK_REALTIME (e.g. the monotonic
clock which is never reset by ntpd or other means to set the clock).
http://subversion.ffado.org/ticket/242

  - Should that new API stay with u_int64_t *local_time (microseconds,
    i.e. a like the struct timeval *tv argument of gettimeofday() but
    rolled out to tv_sec * 1000000 + tv_usec), or should we make use of
    the nanoseconds resolution that the underlying ioctl would offer, e.g.
    as struct timespec *tp like the respective argument of clock_gettime()?
    Even if nanoseconds resolution is not required by the application, the
    application might want to use clock_gettime() along with this new
    libraw1394 API too.

  - Does anybody have a suggestion for a name?  I would tastelessly call it
    raw1394_read_cycle_timer2().  Or raw1394_read_cycle_timer_and_clock()
    perhaps?

3.a. Add a unit test of the add-descriptor API to testlibraw.

4.a  Add a unit test of the new read-cycle-timer API to testlibraw.

5. Release libraw1394 v2.1.0.

These are rather simple and straightforward steps, so I should just do them
rather than talk about them...  Meanwhile, opinions on the questions above
are appreciated.

6./7. Get the bus topology change related bugs sorted out; implement
multichannel reception.
-- 
Stefan Richter
-=====-===-- -=-= -=-==
http://arcgraph.de/sr/



