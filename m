Date: Wed, 26 Mar 2008 11:35:29 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: juju/capture_dequeue : f->frame.timestamp = 0;
Message-ID: <20080326103529.GA26030@frolo.macqel>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: libdc1394-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

Hi all,

I try to switch my libdc1394-based program from the old linux stack to the new
(juju) stack.

My program relies on timestamps being correctly given for each frame,
and fails because libdc1394/dc1394/juju/capture.c:platform_capture_dequeue
currently has :

	f->frame.timestamp = 0;

for each frame.

Will that be fixed or is there a big technical problem to give correct
timestamps with the juju stack ?

Philippe



