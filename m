Message-ID: <59ad55d30704111544g1f0f98adxdfc70be0c7b564f7@mail.gmail.com>
Date: Wed, 11 Apr 2007 18:44:33 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH 1/5] Byteswap iso header so all headers are presented as
	be32.
In-Reply-To: <461D6132.8030000@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <1176243080579-git-send-email-krh@redhat.com>
	<461D6132.8030000@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On 4/11/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Patch 1, 2, 3, 5 committed to linux1394-2.6.git.
> Am uneasy about that ->expecting_cc_ua = 1 thing.

Great, thanks.  The main motivation behind the fw-sbp2.c error
handling patch was to add an agent reset to the error handler.  If you
think moving the error handler around is a bad idea, let's just drop
that, but I'd like to add the agent reset.

cheers,
Kristian



