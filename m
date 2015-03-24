Mime-Version: 1.0
Date: Tue, 24 Mar 2015 07:11:35 -0800
Message-ID: <418E609A439.00000165magnusla@inbox.com>
From: Magnus La <magnusla@inbox.com>
Subject: Driver traffic sniffing?
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I've been searching for a way to sniff the firewire traffic of a system (vi=
a the driver). All my searches for doing this in linux have ended with the =
requirement to buy a NON-OHCI compliant card (based on TI PCILynx-2 and the=
n using the nosy-driver). But buying one of those doesn't seem to be that e=
asy nowadays.

However, to me it seems that that would only be required if one wanted to s=
niff the traffic between two other firewire devices (which is not possible =
on OHCI-compliant cards since the traffic aimed at another devices must be =
dropped). But in many cases it would probably be perfectly acceptable to ju=
st sniff the traffic that is leaving/arriving the firewire driver (that is,=
 only between my system and the connected firewire device).

This is possible in Windows, on any OHCI-compliant card, via applications s=
uch as bushound.

I might be blind but I can't find anyone doing that or even discussing the =
possibility in Linux so it makes me wonder if I'm missing something obvious=
, is it not feasible? Is something available to do this?

Regards,

Magnus

____________________________________________________________
Can't remember your password? Do you need a strong and secure password?
Use Password manager! It stores your passwords & protects your account.
Check it out at http://mysecurelogon.com/password-manager





