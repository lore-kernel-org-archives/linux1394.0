Message-ID: <59ad55d30707310745n2a7f022bm6d50f9a75e46538c@mail.gmail.com>
Date: Tue, 31 Jul 2007 10:45:56 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH] firewire: fw-sbp2: set correct maximum payload (fixes
	CardBus adapters)
In-Reply-To: <tkrat.8daf314efdd245f1@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.8daf314efdd245f1@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

On 7/21/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> As far as I know, all CardBus FireWire 400 adapters have a maximum
> payload of 1024 bytes which is less than the speed-dependent limit of
> 2048 bytes.  Fw-sbp2 has to take the host adapter's limit into account.
>
> This apparently fixes Juju's incompatibility with my CardBus cards, a
> NEC based card and a VIA based card.

Yes, looks good to me.

thanks,
Kristian



