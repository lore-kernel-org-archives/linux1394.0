Message-ID: <59ad55d30707310804r61f8f68bk282e9b9943106e83@mail.gmail.com>
Date: Tue, 31 Jul 2007 11:04:43 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH update] firewire: fw-sbp2: sanitize list handling
In-Reply-To: <tkrat.24409029c8b9f9e7@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.5b5d4afd766f775e@s5r6.in-berlin.de>
	<tkrat.794e8bbb5708ce25@s5r6.in-berlin.de>
	<tkrat.24409029c8b9f9e7@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

On 7/28/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Date:
> From: Stefan Richter <stefanr@s5r6.in-berlin.de>
> Subject: firewire: fw-sbp2: sanitize list handling
>
>   - The ORB list iteration unsafely removed list items under itself.

No, not unsafely: we remove the item and then *always* break out of
the loop.  There is nothing unsafe about it, and list_for_each_safe()
is a more expensive looping construct that we don't need here.

>   - The "ORB found" logic relied on implementation details of
>     list_for_each_entry and was unreadable.

I don't know about unreadable.  If this was an integer loop running
from 0 to, say, num_orbs, checking i == num_orbs to see whether we
iterated through the loop without finding anything would be clear.
The check here is equivalent. To me, using the 'found'  variable is
extra work, duplicating state information we already have.  Anyway...
a lot of loops in the kernel do this, so I guess this one is me
against the world...

> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
> Update: added list_for_each_safe fix
>
>  drivers/firewire/fw-sbp2.c |    8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> Index: linux/drivers/firewire/fw-sbp2.c
> ===================================================================
> --- linux.orig/drivers/firewire/fw-sbp2.c
> +++ linux/drivers/firewire/fw-sbp2.c
> @@ -287,10 +287,11 @@ sbp2_status_write(struct fw_card *card,
>                   void *payload, size_t length, void *callback_data)
>  {
>         struct sbp2_device *sd = callback_data;
> -       struct sbp2_orb *orb;
> +       struct sbp2_orb *orb, *next;
>         struct sbp2_status status;
>         size_t header_size;
>         unsigned long flags;
> +       bool found = false;
>
>         if (tcode != TCODE_WRITE_BLOCK_REQUEST ||
>             length == 0 || length > sizeof(status)) {
> @@ -310,17 +311,18 @@ sbp2_status_write(struct fw_card *card,
>
>         /* Lookup the orb corresponding to this status write. */
>         spin_lock_irqsave(&card->lock, flags);
> -       list_for_each_entry(orb, &sd->orb_list, link) {
> +       list_for_each_entry_safe(orb, next, &sd->orb_list, link) {
>                 if (STATUS_GET_ORB_HIGH(status) == 0 &&
>                     STATUS_GET_ORB_LOW(status) == orb->request_bus &&
>                     orb->rcode == RCODE_COMPLETE) {
>                         list_del(&orb->link);
> +                       found = true;
>                         break;
>                 }
>         }
>         spin_unlock_irqrestore(&card->lock, flags);
>
> -       if (&orb->link != &sd->orb_list)
> +       if (found)
>                 orb->callback(orb, &status);
>         else
>                 fw_error("status write for unknown orb\n");
>
> --
> Stefan Richter
> -=====-=-=== -=== ===-=
> http://arcgraph.de/sr/



