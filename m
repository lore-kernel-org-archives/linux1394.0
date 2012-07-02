Date: Mon, 2 Jul 2012 19:46:17 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Bugzilla traffic on the mailinglist
Message-ID: <20120702194617.29967903@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

the kernel.org admins brought the e-mail reception interface of
bugzilla.kernel.org back into operation about two weeks ago.  If a
[Bug 12345] string is present in the subject header and
bugzilla-daemon@bugzilla.kernel.org is in the cc list, the mail body
without signature gets added as comment to the respective bug.  Mail from
people who have created themselves an account at bugzilla.kernel.org is
associated with that account; mail from everybody else is added under an
anonymous account and the From: header is included in the comment.

Yesterday I also configured that linux1394-devel gets Cc'd to any traffic
regarding bugs which are assigned to the 1394 drivers component.  You
probably have seen some respective messages already.  I expect these
messages to be infrequent since we are virtually bug free. ;-)

Later yesterday I added a filter rule to
linux1394-devel@lists.sourceforge.net's list configuration to put all
mails from bugzilla-daemon@bugzilla.kernel.org into the moderation queue.
This adds latency, but this way I can discard duplicate messages and
administrative messages.  If this becomes too much of a nuisance to me, I
might drop that rule again.

Anyhow; I hope bugzilla.kernel.org will remain recognized as what it
currently is:  Merely a tracker, not so much a tool for reporting and
discussion.  The mere existence of a bug tracker misguides users to send
reports there rather than to the proper mailinglist; but now at least those
reports get seen on the list too.
-- 
Stefan Richter
-=====-===-- -=== ---=-
http://arcgraph.de/sr/



