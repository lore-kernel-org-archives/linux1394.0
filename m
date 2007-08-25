Message-ID: <46CFEFC4.7040005@s5r6.in-berlin.de>
Date: Sat, 25 Aug 2007 11:00:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Add ref-counting for sbp2 orbs.
References: <1187996398981-git-send-email-krh@redhat.com>
	<tkrat.4488cc784faf0486@s5r6.in-berlin.de>
In-Reply-To: <tkrat.4488cc784faf0486@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

> On noncoherent architectures, orb->callback == complete_command_orb will
> memcpy the whole SCSI command buffer for READ-like SCSI commands.

IOMMU-less noncoherent architectures, that is.
-- 
Stefan Richter
-=====-=-=== =--- ==--=
http://arcgraph.de/sr/



