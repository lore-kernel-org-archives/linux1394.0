From: Ben Collins <bcollins@debian.org>
Subject: New host_info interfaces
Message-ID: <20030418220846.GP2528@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 18 15:19:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

It finally happened. I got tired of looking at each driver implementing
it's own host_info housekeeping. I've added several new highlevel
functions for registering, destroying and querying host info pointers
and binding them to host/driver pairs.

I've converted everything over to using them. The only real difference
in the driver API itself is that add_host is now called with a struct
hpsb_highlevel *hl argument in addition to the host pointer. The reason
is that add_host is called from hpsb_register_highlevel(), which means
that the driver does not know it's highlevel handle when add_host is
initially called (not the case when add_host gets called from
hpsb_add_host, but that's not always the case, so this works in both
cases).

I'm getting ready to commit the descriptions of the functions in
highlevel.h. I'm hoping that those along with the complete subsystem as
an example is enough, but I may be wrong. Don't hesitate to ask
questions.

Note, for trunk this is step 1 of a two stage conversion to kobjects.
The linux-2.4 branch wont change.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



