Message-ID: <e6babb600611221628nd9430c6pe3ab36e9862b3b6d@mail.gmail.com>
Date: Wed, 22 Nov 2006 17:28:28 -0700
From: "Robert Crocombe" <rcrocomb@gmail.com>
Subject: Re: ieee1394: host adapter disappears on 1394 bus reset
In-Reply-To: <4564C4C7.5060403@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <e6babb600611220731p67b15e51q95f524683070ae80@mail.gmail.com>
	<4564C4C7.5060403@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>, linux-kernel <linux-kernel@vger.kernel.org>

On 11/22/06, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> It would be nice if you create an entry at bugzilla.kernel.org.

Okay, bug # is 7569.

> One thing you could try next is to add a debug logging macro which
> prints the contents of OHCI1394_IntEventClear, OHCI1394_IntEventSet, and
> OHCI1394_IntMaskSet, right after ohci1394's call to
> hpsb_selfid_complete. (I'm merely poking in the dark here.)

We're just entering a holiday weekend here (Thursday is Thanksgiving),
but I will try when I return on Monday.

Thanks.

-- 
Robert Crocombe
rcrocomb@gmail.com



