Message-ID: <ec7e303704101015061432b52a@mail.gmail.com>
From: David Madsen <david.madsen@gmail.com>
Reply-To: David Madsen <david.madsen@gmail.com>
Subject: Isochronos receive operation
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 10 15:10:41 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

I have recently been digging into doing some firewire programming and
have run into a bit of a problem.  I started by using the older
receive API to set up the handler and this seems to work just fine.  I
start the iterate loop and the data starts coming every time.  I
started migrating this code to the newer API but here is where I have
run into a snag.  After doing the recv_init and recv_start I then drop
into a loop that calls loop_iterate.  Sometimes this works and I start
getting data, other times it just dies with nothing.  It sometimes
goes back and forth, one time working, the next time i run the program
it doesn't, and continues back and forth like this.  Removing and
reinserting the firewire modules seems to have no effect.

I have also noticed that the interrupt counter from /proc/interrupts
does not increment at all the times that it isn't working. I turned
debugging on in the kernel modules and this is reflected in the debug
output as well.  When it works I get a line stating that bufferfill
mode has been set up and the interrupts are shown as IntEvent 0x80,
the times it doesn't work I usually just get one interrupt event 0x80
and from then on, no more.  This is running on an Adaptec 4300 that
has the TI chipset.  I'm wondering what fundamental differences there
might be in the way these two different API's acknowledge / clear the
interrupts?  Any ideas?

--Dave Madsen



