Message-ID: <36308.216.47.222.50.1080825340.squirrel@www.microplexus.net>
Subject: Re: LaCie 200gb, Fedora Core 1 -- non-standard ROM format (0 quads), cannot parse
From: "William D. Ezell" <William.Ezell@microplexus.net>
In-Reply-To: <orad1w3bhz.fsf@free.redhat.lsd.ic.unicamp.br>
References: <200403311936.i2VJaevs015660@einhorn.in-berlin.de>
        <orad1w3bhz.fsf@free.redhat.lsd.ic.unicamp.br>
Reply-To: William.Ezell@microplexus.net
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr  1 05:16:29 2004
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: oliva@lsd.ic.unicamp.br
Cc: stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net

Thanks to both of you for your assistance in getting my drive online.  The
log output from sbp2's load still reads largely the same as the fragment
posted.  By all appearances, to me at least, it still does look as if the
protocol driver is unable to identify what kind of device it's seeing. 
I'd think that would be an impass.  However, I tried rescan-scsi-bus and
it came online.

I'll probably transition to FC2 in May for other reasons so my present
working config is good enough to meet my needs.  I do appreciate the
assistance.

Regards,
Bill

----------------------------------------------------
Help fight Spam/UCE
visit http://www.cauce.org


> On Mar 31, 2004, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>
>> I had a quick look on the README you provide there. You seem to
>> address the scsi rescan issue.
>
> Pretty much.
>
>> However the original poster cannot access the drive because it is not
>> even recognized at the CSR level.
>
> Oddly, after running rescan-scsi-bus, he was able to access it.  Maybe
> he just failed to post enough info.  My experience has been that
> pointing people at this file when they mention IEEE1394 regressions in
> FC1 has solved the issue in 99.9% of the times.  Actually, I can't
> remember a single time that it didn't fix such a regression :-)
>
> --
> Alexandre Oliva             http://www.ic.unicamp.br/~oliva/
> Red Hat Compiler Engineer   aoliva@{redhat.com, gcc.gnu.org}
> Free Software Evangelist  oliva@{lsd.ic.unicamp.br, gnu.org}






