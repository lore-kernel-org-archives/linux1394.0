Subject: Re: ohci1394.c comments up to date?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <b9c1781b9f043311709ef5a793f7b6d6@key.net>
References: <b9c1781b9f043311709ef5a793f7b6d6@key.net>
Message-Id: <1118865143.6082.98.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 15 13:00:53 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2005-06-15 at 11:30 -0700, Travis Griggs wrote:
> The comments at the top of the ohci1394.c states:
> 
> ...
>   * Things implemented, but still in test phase:
>   * . Iso Transmit
Not true

>   * Things not implemented:
>   * . DMA error recovery
Not sure. Level of error handling is always a variable thing. We do not
know exactly what this means.

> Is this still true?

Not necessarily, without checking the revision logs, I bet they refer to
the legacy iso implementation. My general rule is to never trust
comments, only the source is authoritative. But they can provide some
guidance in helping to navigate source, provide hints at design or
usage, or determine where to spend time analysing things more deeply.





