Message-ID: <59ad55d30701151141n72e3e99ey509d859c272b8bda@mail.gmail.com>
Date: Mon, 15 Jan 2007 14:41:15 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH] ieee1394: sbp2: remove bogus "emulated" host flag
In-Reply-To: <tkrat.cd304ed480ae458e@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.cd304ed480ae458e@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-scsi@vger.kernel.org

On 1/14/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> There is no emulation going on here.
...

> -       .emulated                = 1,

Not sure what this flag does, but I copied it over to fw-sbp2.c.  If
it's bogus, I guess we should drop it from fw-sbp2.c too.

Kristian



