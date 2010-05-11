Date: Tue, 11 May 2010 12:13:02 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: An API deficiency
Message-ID: <20100511161302.GB11700@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm writing a program for the new stack that implements the FCP
protocol, and I've discovered a minor problem.  I open the local node
to modify the config rom, allocate handlers for the FCP request
region and my other register spaces, etc.

When an FCP request comes in from a remote computer, I can send the
rcode using the FW_CDEV_IOC_SEND_RESPONSE ioctl, but sending the FCP
response becomes a bit trickier, because I have no way of knowing
which remote computer sent the request.  At the moment, I work around
this by having the user give the name of the /dev/fw* entry
corresponding to the remote machine, but that's an ugly stopgap.

What I'd like to propose is a new ioctl, something like
FW_CDEV_IOC_OPEN_CALLER, to which you pass a handle from an incoming
fw_cdev_event_request (so you must call it before you do
FW_CDEV_IOC_SEND_RESPONSE), and which returns a new file descriptor,
corresponding to the remote machine, on which one can do the usual
ioctls including GET_INFO and SEND_REQUEST.

Security is an obvious issue, since this may allow an app to
communicate with devices whose device nodes are not openable by the
app, but that device talked to the app first. . .

Anyway, does anyone have any better suggestions?

			-- JF



