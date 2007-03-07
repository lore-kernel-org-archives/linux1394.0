Message-ID: <45EF30E8.1090903@s5r6.in-berlin.de>
Date: Wed, 07 Mar 2007 22:38:48 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: fixed-history juju branch at git.kernel.org (was Re: [PATCH] Scheduled
	removal of SA_xxx interrupt flags fixups 3)
References: <tkrat.fe9aa77da3ab3b81@s5r6.in-berlin.de>
	<45ED7E81.5060002@redhat.com>
In-Reply-To: <45ED7E81.5060002@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

> Stefan Richter wrote:
>> I think I will finally construct a Juju topic branch in
>> linux1394-2.6.git.  This branch which will get infrequent merges from
>> Linus' releases (only when there are relevant API changes) but will be
>> frequently merged to the master branch.  That way I can have a fixed
>> history of Juju

I could
  - base that branch on 2.6.20 and include both
    "Add PCI class ID for firewire OHCI controllers." and
    "firewire: fw-ohci: remove unnecessary macro"
  - base it on 2.6.21-rc3 and include
    "firewire: fw-ohci: remove unnecessary macro"
    ("Add PCI class ID..." was merged post 2.6.20, pre 2.6.21-rc1)
  - base it on 2.6.20 and omit both
    "Add PCI class ID for firewire OHCI controllers." and
    "firewire: fw-ohci: remove unnecessary macro"

Do you have a preference or don't you care? :-)
I'm tempted to do the latter.

(It's this:
http://me.in-berlin.de/~s5r6/linux1394/merged/in_2.6.21/221-add-pci-class-id-for-firewire-ohci-controllers.patch
http://me.in-berlin.de/~s5r6/linux1394/submitted/254a-firewire-fw-ohci-remove-unnecessary-macro.patch
)
-- 
Stefan Richter
-=====-=-=== --== --===
http://arcgraph.de/sr/



