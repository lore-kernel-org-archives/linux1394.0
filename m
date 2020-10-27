MIME-Version: 1.0
References: <20201026215138.3893732-1-arnd@kernel.org>
 <20201027001316.GA27589@workstation>
In-Reply-To: <20201027001316.GA27589@workstation>
From: Arnd Bergmann <arnd@kernel.org>
Date: Tue, 27 Oct 2020 13:48:14 +0100
Message-ID: <CAK8P3a0r0Yy2TWv6gWPUW9rJVuBC9oPAbQgsNQL3TBm+UYrW5Q@mail.gmail.com>
Subject: Re: [PATCH] firewire: fix function type cast warning
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arnd Bergmann <arnd@kernel.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, "Gustavo A. R. Silva" <gustavoars@kernel.org>, Arnd Bergmann <arnd@arndb.de>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, oscar.carter@gmail.com

On Tue, Oct 27, 2020 at 1:13 AM Takashi Sakamoto
<o-takashi@sakamocchi.jp> wrote:
> On Mon, Oct 26, 2020 at 10:51:27PM +0100, Arnd Bergmann wrote:
> > From: Arnd Bergmann <arnd@arndb.de>
> >
> > gcc -Wextra complains about a suspicious cast:
> >
> > rivers/firewire/core-cdev.c:985:8: warning: cast between incompatible f=
unction types from =E2=80=98void (*)(struct fw_iso_context *, dma_addr_t,  =
void *)=E2=80=99 {aka =E2=80=98void (*)(struct fw_iso_context *, long long =
unsigned int,  void *)=E2=80=99} to =E2=80=98void (*)(struct fw_iso_context=
 *, u32,  size_t,  void *, void *)=E2=80=99 {aka =E2=80=98void (*)(struct f=
w_iso_context *, unsigned int,  long unsigned int,  void *, void *)=E2=80=
=99} [-Wcast-function-type]
> >
> > The behavior is correct in the end, but this is more clearly
> > expressed using a transparent union.
> >
> > Fixes: 872e330e3880 ("firewire: add isochronous multichannel reception")
> > Signed-off-by: Arnd Bergmann <arnd@arndb.de>
> > ---
> >  drivers/firewire/core-cdev.c |  6 +++---
> >  drivers/firewire/core-iso.c  |  2 +-
> >  include/linux/firewire.h     | 17 ++++++++---------
> >  3 files changed, 12 insertions(+), 13 deletions(-)
>
> Oscar Carter has posted a patch to fix it.
> https://sourceforge.net/p/linux1394/mailman/message/37024966/
>
> I don't know exactly but maintainers seems to overlook it...

Right, that seems fairly similar to my version but avoids the GNU
extension, so it would be better that version.

       Arnd



