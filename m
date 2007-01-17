Message-ID: <59ad55d30701170911q62fd72b8qe506841284374155@mail.gmail.com>
Date: Wed, 17 Jan 2007 12:11:20 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH] firewire: consistent usage of node_id
In-Reply-To: <tkrat.b6a8c504a55bf75a@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.b6a8c504a55bf75a@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 1/14/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Definitions as per IEEE 1212 and IEEE 1394:
>
>      Node ID: Concatenation of bus ID and local ID. 16 bits long.
>       Bus ID: Identifies a particular bus within a group of buses
>               interconnected by bus bridges.
>     Local ID: Identifies a particular node on a bus.
>       PHY ID: Local ID of IEEE 1394 nodes. 6 bits long.
>
> Never ever use a variable called node_id for anything else than a node ID.

Yes, I am aware of this inconsistency in the code and it's something
that's been annoying me, so thanks for looking into it.  However, it's
one of those fixes where it's easy to miss a spot or mis-read the
code, because it's implicit what the code expects.  I was considering
introducing a __bitwise typedef for fw_node_id_t and fw_phy_id_t, but
it feels a bit to pedantic and would be a lot more useful if gcc
proper could catch it instead of sparse.

> This contains also a fix of a lock-up in the failure path of
> ohci_enable_phys_dma().

Oh, oops, that's really stupid.  This probably deserves it's own patch though.

> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>
>  *Beware!* This was only compile-tested.

Exactly, I want to give it a close review and the test it here before
committing this, but it's the right idea.

thanks,
Kristian



