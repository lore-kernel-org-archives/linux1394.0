From: Olaf Hering <olh@suse.de>
Subject: Re: ip1394: eth1: Could not allocate isochronous receive context for the broadcast channel
Message-ID: <20040719111325.GC10670@suse.de>
References: <20040716134145.GA801@suse.de> <1090021160.2729.7.camel@dell>
Mime-Version: 1.0
In-Reply-To: <1090021160.2729.7.camel@dell>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 19 04:14:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: linux1394-devel@lists.sourceforge.net

 On Fri, Jul 16, Steve Kinneberg wrote:

> Olaf,
> Could you try the following patch?  If my understanding of the problem
> is correct, it should clear up the problem some people, including
> yourself, are having.  What I believe is the problem is that rawiso
> cannot handle buffer allocations where the receive buffer exceeds
> PAGE_SIZE.  This patch simply limits the receive buffer size so that it
> does not exceed PAGE_SIZE.  The long term fix is to change rawiso so
> that it is not limited by PAGE_SIZE.

And I get this on the server side, the G4.

Jul 19 13:06:48 nectarine in.ftpd[6897]: connect from 1.1.1.2 (1.1.1.2)
Jul 19 13:06:48 nectarine kernel: ip1394: No more tlabels left while sendin=
g to node 0-00:1023
Jul 19 13:07:19 nectarine last message repeated 13767 times
Jul 19 13:07:41 nectarine last message repeated 11471 times

It does not have your patch, no idea if it would make a difference.

--=20
USB is for mice, FireWire is for men!

sUse lINUX ag, n=C3=9CRNBERG



