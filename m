Message-ID: <531E579C.6080506@hurleysoftware.com>
Date: Mon, 10 Mar 2014 20:23:56 -0400
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: Fix config ROM overwrite race
References: <d2b91d4000e7e3a8d8de01d1fa3e148c@gatzka.org>	<1392396745-4279-1-git-send-email-peter@hurleysoftware.com>	<611df9cbfde2cc5ff37b75b306afb9ba@gatzka.org>	<530369E3.1020408@hurleysoftware.com>
	<2ec834ae1ccaff3ef93a32e5d59d93c0@gatzka.org>
In-Reply-To: <2ec834ae1ccaff3ef93a32e5d59d93c0@gatzka.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: linux1394-devel@lists.sourceforge.net

On 02/18/2014 09:41 AM, Stephan Gatzka wrote:
> And I forgot something to mention.
>
> In any case, if we have the "split config ROM update", we have to issue
> a flush_writes() after setting register ConfigRomMap while holding the
> spin lock.
> Otherwise, Host-PCI bridges might delay the PCI writes.

Stephan,

PCI write flushing shouldn't be necessary because the actual ConfigROMmap
update takes place on the bus reset (and writes are flushed as a side
effect of the initiated reset), and thus is really orthogonal
to the ohci->lock (which is strictly a cpu construct).

I think what you may have been seeing is the race fixed by patch 2/2.

Of course, as I said before, these patches do not address being able to read
an incomplete or partially-overwritten config rom between the start of
bus reset and the config ROM fixup in bus_reset_work; however, the
config ROM header should now always be 0 in this case.

Regards,
Peter Hurley






