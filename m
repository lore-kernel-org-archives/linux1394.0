From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] ieee1394/ohci1394 : CycleTooLong interrupt management
In-Reply-To: <200603171437.57519.jeanbaptiste@maunakeatech.com>
Message-ID: <tkrat.6f7cb1ffe1d70bc4@s5r6.in-berlin.de>
References: <200603171437.57519.jeanbaptiste@maunakeatech.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 17 13:07:08 2006
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jean-Baptiste Mur <jeanbaptiste@maunakeatech.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel <linux-kernel@vger.kernel.org>

Jean-Baptiste MUR wrote:
...
> Kernel version : 2.6.16-rc4

(actually plus an ohci1394 patch from the linux1394 development tree)

...
> +                /* If this event occurs, we try to reactivate the "cycle 
> master" bit. */
> +                reg_write(ohci, OHCI1394_LinkControlSet, 
> OHCI1394_LinkControl_CycleMaster);
...

Three minor nits:

There are tabs replaced by spaces and superfluous line breaks inserted
in your posting. Take care that the mailer does not mangle whitespace.
If you cannot prevent this nor switch the mailer, send the patch as
attachment without recoding (i.e. 7bit encoding, not base64 or the
like).

Take care of a maximum line length of 80 characters. For example:

		/* Try to reactivate the "cycle master" bit. */
		reg_write(ohci, OHCI1394_LinkControlSet,
			  OHCI1394_LinkControl_CycleMaster);

The comment is unnecessary since the actual code is clear enough, at
least IMO.

Anyway, thanks again for identifying this problem.
-- 
Stefan Richter
-=====-=-==- --== =---=
http://arcgraph.de/sr/




