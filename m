Subject: Re: khpsbpkt: kfree_skb passed an skb still on a list
References: <200403242100.i2OL0Fok011532@einhorn.in-berlin.de>
From: Alexandre Oliva <oliva@lsd.ic.unicamp.br>
In-Reply-To: <200403242100.i2OL0Fok011532@einhorn.in-berlin.de>
Message-ID: <orbrmlx4se.fsf@livre.redhat.lsd.ic.unicamp.br>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 24 14:25:06 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 24, 2004, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:

> On 24 Mar, Alexandre Oliva wrote:
>> I'd had a number of `aborting sbp2 command' error before, but those
>> don't appear to be critical.

> Depends on what is critical in your eyes. Aborted commands are
> generally critical WRT data integrity.

If they were actual I/O errors, I'd hope the raid subsystem to take
the failing raid member off line, but it didn't.  I thought it retried
the I/O and eventually succeeded, but am I assuming too much?  Is it
assuming too much to expect it to either complete the I/O successfully
or report an error to the caller?  I don't have any evidence of data
corruption caused by these aborted commands, and I'm getting several
of them with -r1192.

-- 
Alexandre Oliva             http://www.ic.unicamp.br/~oliva/
Red Hat Compiler Engineer   aoliva@{redhat.com, gcc.gnu.org}
Free Software Evangelist  oliva@{lsd.ic.unicamp.br, gnu.org}



