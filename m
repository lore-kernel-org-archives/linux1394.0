Subject: Re: LaCie 200gb, Fedora Core 1 -- non-standard ROM format (0 quads), cannot parse
References: <200403311936.i2VJaevs015660@einhorn.in-berlin.de>
From: Alexandre Oliva <oliva@lsd.ic.unicamp.br>
In-Reply-To: <200403311936.i2VJaevs015660@einhorn.in-berlin.de>
Message-ID: <orad1w3bhz.fsf@free.redhat.lsd.ic.unicamp.br>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 31 14:20:14 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: William.Ezell@microplexus.net, linux1394-devel@lists.sourceforge.net

On Mar 31, 2004, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:

> I had a quick look on the README you provide there. You seem to
> address the scsi rescan issue.

Pretty much.

> However the original poster cannot access the drive because it is
> not even recognized at the CSR level.

Oddly, after running rescan-scsi-bus, he was able to access it.  Maybe
he just failed to post enough info.  My experience has been that
pointing people at this file when they mention IEEE1394 regressions in
FC1 has solved the issue in 99.9% of the times.  Actually, I can't
remember a single time that it didn't fix such a regression :-)

-- 
Alexandre Oliva             http://www.ic.unicamp.br/~oliva/
Red Hat Compiler Engineer   aoliva@{redhat.com, gcc.gnu.org}
Free Software Evangelist  oliva@{lsd.ic.unicamp.br, gnu.org}



