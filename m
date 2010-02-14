Date: Sun, 14 Feb 2010 23:04:27 +0100
From: "Matthias B." <msbREMOVE-THIS@winterdrache.de>
Subject: Register access failure - please notify linux1394-devel@lists.sf.net
Message-ID: <20100214230427.1d549380@ninja>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

my kernel just said this to me:

firewire_ohci: Register access failure - please notify
linux1394-devel@lists.sf.net firewire_ohci: PCI posted write error
firewire_ohci: PCI posted write error
firewire_ohci: PCI posted write error
firewire_ohci: PCI posted write error


and about 2 minutes later it locked up completely. I've been having
problems with random lockups for some time now and am looking for the
culprit. However, this is the first time the above message has appeared
in my kernel log. The other lockups were never accompanied by any kind
of error message. What does the above message mean? And more
importantly, why is firewire_ohci doing anything in the first place,
when I've never attached a Firewire device in my life?

MSB

-- 
Murphy was an optimist!




