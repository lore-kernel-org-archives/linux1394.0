From: "Alan Perry" <alanp@snowmoose.com>
Subject: librom1394/libavc1394 for targets
MIME-Version: 1.0
Message-Id: <20021014193526.C434642C6B@smtp-relay.omnis.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 14 12:36:04 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I posted something about this a while back, but I have put a bit more
work into it and have something a bit more concrete.

I would like to do an AV/C implementation for target devices.  I looked
at the existing libavc1394 and it seems oriented to controller devices. 
I worked on a lot of the 1394 TA A/V specs and I would like to make a
free implementation available to encourage their use.  (BTW, if anyone
wants to hire a software engineer who knows the AV/C and related specs,
I am available.)

One big problem that I see is the lack of a common config ROM interface
used across the Linux 1394 work.  How do I implement a device that
implements both, say, SBP and AV/C, but keep the modules separate. 
IIRC, the current SBP modules presumes it is the only thing that needs
config tom entries.  A common config ROM module is probably needed
(which I could do, but don't really want to).

The thing that I want to do is implement AV/C unit and subunit target
modules that could be easily hooked into applications so that set-top
boxes and small devices running Linux could be easily made to support
1394.  I would guess that this work would need to be integrated with the
current libavc1394 work, but I presume that I need to talk to Dan D. to
figure out the best way to go about this.

So, what should I do next?

alan perry





