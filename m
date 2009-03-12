Message-ID: <49B943E6.5010802@s5r6.in-berlin.de>
Date: Thu, 12 Mar 2009 18:18:30 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 12725] login into firewire disk fails with 64K PAGE_SIZE
	kernel on ppc64
References: <20090218104503.9E274108041@picon.linux-foundation.org>
	<499C1D17.9010801@s5r6.in-berlin.de>
In-Reply-To: <499C1D17.9010801@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote on 2009-02-18:
[from the bug reporter's PMac G5:]
>> firewire_ohci: Added fw-ohci device 0001:03:0e.0, OHCI version 1.0
>> firewire_core: created device fw0: GUID 000a95fffebab0e8, S800
...
> (Unrelated side note:  Funny that Apple configure their FireWire 800
> controllers as OHCI 1.0 controllers rather than OHCI 1.1.  Evidently
> they stopped to care about details.)

To do them justice:  Their newest hardware got it right.  Not only do
they finally provide 1394b/S800 at the lower end of their product range,
they also configure them as OHCI 1.1 controllers.  (Seen in a dmesg of a
2009 Mac mini on LKML.)  Thumbs up.
-- 
Stefan Richter
-=====-==--= --== -==--
http://arcgraph.de/sr/



