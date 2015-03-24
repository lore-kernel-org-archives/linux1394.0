MIME-Version: 1.0
In-Reply-To: <418E609A439.00000165magnusla@inbox.com>
References: <418E609A439.00000165magnusla@inbox.com>
Date: Wed, 25 Mar 2015 01:19:56 +0900
Message-ID: <CAEwokKEBZPccfZWuF7tW=WfidSDegHC9dBJ_S4irQH+g30XGTQ@mail.gmail.com>
Subject: Re: Driver traffic sniffing?
From: timecop <timecop@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Magnus La <magnusla@inbox.com>
Cc: linux1394-devel@lists.sourceforge.net

Buying pcilynx2 card is easy - unibrain makes them and they're a
standard stock item -
http://www.unibrain.com/products/fireboard-400-1394a-lynx-2-pci-adapter/
https://www.1394store.com/eshop/product.asp?dept_id=3D41&pf_id=3D1701

Probably because nobody was interested in debugging and logging
traffic on the same machine for performance/whatever reasons.

On Wed, Mar 25, 2015 at 12:11 AM, Magnus La <magnusla@inbox.com> wrote:
> Hi,
>
> I've been searching for a way to sniff the firewire traffic of a system (=
via the driver). All my searches for doing this in linux have ended with th=
e requirement to buy a NON-OHCI compliant card (based on TI PCILynx-2 and t=
hen using the nosy-driver). But buying one of those doesn't seem to be that=
 easy nowadays.
>
> However, to me it seems that that would only be required if one wanted to=
 sniff the traffic between two other firewire devices (which is not possibl=
e on OHCI-compliant cards since the traffic aimed at another devices must b=
e dropped). But in many cases it would probably be perfectly acceptable to =
just sniff the traffic that is leaving/arriving the firewire driver (that i=
s, only between my system and the connected firewire device).
>
> This is possible in Windows, on any OHCI-compliant card, via applications=
 such as bushound.
>
> I might be blind but I can't find anyone doing that or even discussing th=
e possibility in Linux so it makes me wonder if I'm missing something obvio=
us, is it not feasible? Is something available to do this?
>
> Regards,
>
> Magnus
>
> ____________________________________________________________
> Can't remember your password? Do you need a strong and secure password?
> Use Password manager! It stores your passwords & protects your account.
> Check it out at http://mysecurelogon.com/password-manager
>
>
>
> -------------------------------------------------------------------------=
-----
> Dive into the World of Parallel Programming The Go Parallel Website, spon=
sored
> by Intel and developed in partnership with Slashdot Media, is your hub fo=
r all
> things parallel software development, from weekly thought leadership blog=
s to
> news, videos, case studies, tutorials and more. Take a look and join the
> conversation now. http://goparallel.sourceforge.net/
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel



