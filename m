Subject: Re: rawiso update & documentation
References: <20021025233437.A15431@morpheus>
	<3DBADF52.2040609@ict.tuwien.ac.at> <20021026144542.A16521@morpheus>
	<3DBBEBA1.6000108@ict.tuwien.ac.at> <20021027154503.A19415@morpheus>
	<3DBD36DB.4050504@ict.tuwien.ac.at> <20021028094050.A20979@morpheus>
	<3DBE56CB.7030407@ict.tuwien.ac.at>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <3DBE56CB.7030407@ict.tuwien.ac.at>
Message-ID: <m3pttth2kp.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 29 04:09:10 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Dan Maas <dmaas@maasdigital.com>, linux1394-devel@lists.sourceforge.net

Manfred Weihs <weihs@ict.tuwien.ac.at> writes:

[...]

> As I proposed above, you could also report the isochronous activity
> using the read() syscall. And then poll would work as before.
> 
> > I suppose I could add *another* ioctl() that tells you whether a read
> > event() or isochronous activity are pending
> 
> Anyway it would not be correct, that poll reports, that there is data
> to read and then a read would block (because only an ioctl works).

What about just using two file descriptors?  One for the old raw1394
stuff minus the old isochronous raw1394 API, and a new file descriptor
for isochronous traffic?  I haven't followed your discussion closely,
so the suggestion may be irrelevant, but it would be a nice way to
separate the two fundamentally different transmission modes.

Just a thought,
Kristian





