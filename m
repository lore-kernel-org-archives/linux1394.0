MIME-Version: 1.0
In-Reply-To: <tkrat.188ec405b9253375@s5r6.in-berlin.de>
References: <4BF93F10.5070903@s5r6.in-berlin.de>
	<201005232348.o4NNm5kK024726@turbo.physics.adelaide.edu.au>
	<tkrat.188ec405b9253375@s5r6.in-berlin.de>
Date: Mon, 24 May 2010 17:29:28 -0400
Message-ID: <AANLkTin6C4GKraeOfr_UKxMlAQ1a3EMoaJOZVOb1faPq@mail.gmail.com>
Subject: Re: [PATCH] ieee1394: schedule for removal
From: Jarod Wilson <jarod@wilconet.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Mon, May 24, 2010 at 3:31 PM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> All application domains that are supported by the old ieee1394 driver
> stack are supported by the newer firewire driver stack too. =A0(FireWire
> audio came last, in 2.6.32.) =A0There is now good and extensive experience
> with the newer stack from deployment in Fedora since F7 as well as by
> enthusiast users of other distributions. =A0The new drivers have
> consequently been recommended as the default ones since 2.6.33, in order
> to fix some severe usability problems of FireWire on Linux due to
> limitations of the old stack. =A0It is now high time to announce when the
> obsolete drivers will be removed.
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Good riddance.

Acked-by: Jarod Wilson <jarod@redhat.com>

--=20
Jarod Wilson
jarod@wilconet.com



