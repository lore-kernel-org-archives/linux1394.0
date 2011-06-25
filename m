Date: Sat, 25 Jun 2011 12:27:57 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: firewire-cdev ABI: race between first get-info ioctl and bus reset
	events
Message-ID: <20110625122757.7b838bf5@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

ioctl(fd, FW_CDEV_IOC_GET_INFO, ...) is used to set the value of struct
fw_cdev_event_bus_reset.closure in all bus reset events.

However, the kernel may already enqueue bus reset events between open()
and the first get-info ioctl().  These bus reset events will have
fw_cdev_event_bus_reset.closure == 0.  A client's read() event loop needs
to be aware of this condition.  I.e. it should not unconditionally
dereference closure as a pointer to a user object.

(libraw1394 happens to be unaffected; it does not use closure in bus reset
events.)

What do you think should be done about it?

  - Should we just document this at the struct fw_cdev_event_bus_reset
    declaration?

  - Should we change firewire-core to discard bus reset events until the
    client called the get-info ioctl for the first time?

The latter behavior change can only be done unconditionally,
independently of the ABI version that is supported by the client ... since
we don't know which ABI version the client supports until it called the
get-info ioctl.

That said, it seems safe to me for all practical purposes to silently
discard all bus reset events that happen before the first get-info ioctl.
Or ist there /any/ scenario in which a client would want to listen for bus
reset events before having issued a get-info?

A third option would be to queue bus reset events to a shadow list instead
of the regular event list, until the first get-info ioctl.  At that time,
all events from the shadow list are moved over to the regular list, and
subsequent bus resets are queued normally.  However, this would IMO be
over-engineering for a rather marginal issue.  And it would constitute
ABI behavior change too.
-- 
Stefan Richter
-=====-==-== -==- ==--=
http://arcgraph.de/sr/



