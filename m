Subject: Status of a raw1394handle_t handle
From: Daniel Wagner <wagi@gmx.ch>
Message-ID: <873cf2cboq.fsf@hurin.monom.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 12 07:44:20 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

Is there a way to find out which status a raw1394handle_t is?  The
problem I have in my applicaiton is that raw1394_loop_iterate is
called in a helper thread which doesn't do anything besides calling
raw1394_loop_iterate.  It would be very convenient if would be
possible the check if the handle is still open.  In short I'd like to
have something like this:

while (raw1394_handle_status (handle) != ISO_STOP) {
      if (raw1394_loop_iterate (handle))
         break;
}

Is this feature missing or left away with purpose?

thanks,
daniel



