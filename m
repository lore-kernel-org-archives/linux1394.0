From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: RE: rawiso update & documentation
Message-ID: <003701c27eac$3338a460$2b416b82@ai.sri.com>
MIME-Version: 1.0
In-Reply-To: <20021027154503.A19415@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 10:10:03 2002
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Having looked at the discussion of the new rawiso implementations, and
without having looked at the code, I was wondering if anyone could say
whether the video1394 functionality is present:

1. Ability to queue multiple buffers to receive frames of video
2. Ability to specify frame-per-buffer reception
3. Ability to mmap buffers to user space

Especially, I'm concerned with getting a "no-copy" interface to video
frames, with low-cpu overhead (one frame per buffer).  The message about the
iso loop handling 1000 packets before returning is a little scary...

Cheers --Kurt




