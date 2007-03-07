Message-ID: <59ad55d30703071350o7fa1dd11j115d3d0a989c9679@mail.gmail.com>
Date: Wed, 7 Mar 2007 16:50:11 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: fixed-history juju branch at git.kernel.org (was Re: [PATCH]
	Scheduled removal of SA_xxx interrupt flags fixups 3)
In-Reply-To: <45EF30E8.1090903@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.fe9aa77da3ab3b81@s5r6.in-berlin.de>
	<45ED7E81.5060002@redhat.com> <45EF30E8.1090903@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

On 3/7/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> > Stefan Richter wrote:
> >> I think I will finally construct a Juju topic branch in
> >> linux1394-2.6.git.  This branch which will get infrequent merges from
> >> Linus' releases (only when there are relevant API changes) but will be
> >> frequently merged to the master branch.  That way I can have a fixed
> >> history of Juju
>
> I could
>   - base that branch on 2.6.20 and include both
>     "Add PCI class ID for firewire OHCI controllers." and
>     "firewire: fw-ohci: remove unnecessary macro"
>   - base it on 2.6.21-rc3 and include
>     "firewire: fw-ohci: remove unnecessary macro"
>     ("Add PCI class ID..." was merged post 2.6.20, pre 2.6.21-rc1)
>   - base it on 2.6.20 and omit both
>     "Add PCI class ID for firewire OHCI controllers." and
>     "firewire: fw-ohci: remove unnecessary macro"
>
> Do you have a preference or don't you care? :-)
> I'm tempted to do the latter.

Whichever is easier for you.  I'm maintaing a patch in the fedora
kernel RPM, so it's easier for me with the more recent starting point.
 I'll have to merge the fixed branch with the tag the RPM is based on
to create the patch anyway, though, so I guess it doesn't really
matter.

Kristian



