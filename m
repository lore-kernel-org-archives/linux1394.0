Message-ID: <59ad55d30703220716i26d57d59t10d1495bfea58e95@mail.gmail.com>
Date: Thu, 22 Mar 2007 10:16:38 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: Patch: fw-device.h juju stack.
In-Reply-To: <1174422215.7147.7.camel@wombat>
MIME-Version: 1.0
References: <1174422215.7147.7.camel@wombat>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: marcbutler@fastmail.com.au
Cc: linux1394-devel@lists.sourceforge.net

On 3/20/07, Marc Butler <marcbutler@fastmail.com.au> wrote:
> Hi Kristian + list,
>
> Adds constants for phy registers. (FIXME: fw-card.c:398)
> I have tried to be careful: but it is of course prudent to double-check
> the constants.

Great, thanks for looking into this.  What I had in mind when I wrote
the FIXME comments was 1) introduce constants for all the PHY
registers (which you patch adds) and 2) chase down all the places we
use integer constants when accessing PHY registers and replace them
with the new constants.  If you could take a look at 2) too, that'd be
great.

> I thought fw-device.h looked like the most appropriate home.

Yeah... maybe fw-transaction.h is better, it's the catch-all header
file at the moment.  I've been pondering just combining fw-device.h,
fw-topology,h and fw-transaction.h into fw-core.h, which then becomes
the one-stop header for the in-kernel firewire API.

thanks,
Kristian



