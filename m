Subject: Re: PATCH: gasp-666
From: Jurgen Kramer <gtm.kramer@inter.nl.net>
In-Reply-To: <1037324300.2506.3470.camel@stevek>
References: <1037324300.2506.3470.camel@stevek>
Message-Id: <1037350785.953.3.camel@paragon.slim>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 15 01:00:02 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Hi,

It does not seem to apply cleanly:

[root@paragon drivers]# gunzip -cd gasp-666.patch.gz |patch -p0
patching file ieee1394/amdtp.c
patching file ieee1394/csr.c
patching file ieee1394/csr.h
patching file ieee1394/dma.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file ieee1394/dma.c.rej
patching file ieee1394/dv1394.c
patching file ieee1394/eth1394.c
Hunk #2 succeeded at 72 with fuzz 1.
patching file ieee1394/eth1394.h
patching file ieee1394/highlevel.c
patching file ieee1394/highlevel.h
patching file ieee1394/hosts.c
patching file ieee1394/hosts.h
patching file ieee1394/ieee1394.h
patching file ieee1394/ieee1394_core.c
patching file ieee1394/ieee1394_transactions.c
patching file ieee1394/ieee1394_transactions.h
patching file ieee1394/ieee1394_types.h
patching file ieee1394/iso.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file ieee1394/iso.c.rej
patching file ieee1394/nodemgr.c
patching file ieee1394/ohci1394.c
patching file ieee1394/ohci1394.h
patching file ieee1394/raw1394.c
patching file ieee1394/video1394.c

Is it still worth to give it a try?

Cheers,

Jurgen






