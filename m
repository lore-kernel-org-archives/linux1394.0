Message-ID: <40438FC3.60009@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
References: <20040301041558.GJ1078@phunnypharm.org>
In-Reply-To: <20040301041558.GJ1078@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  1 11:45:03 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Ben Collins wrote:
> Anyone using these drivers willing to make the changes to support the
> rawiso code (iso.c) as opposed to directly accessing OHCI? This would
> decouple these drivers from OHCI1394 and would make them more portable
> for new adapters (or adapters on embedded systems).

As for amdtp, I would rather just remove it (and cmp.o with it) instead 
of rewriting it.  It has problems with keeping transmission going across 
bus-resets, and with the new raw1394 iso api, the whole thing would be 
better of as a userspace library (e.g. libiec61883).

I dont think there ever was many users of this driver anyway :/

Kristian



