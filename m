Message-ID: <59ad55d30801192032h14774897q5f4a08019803df39@mail.gmail.com>
Date: Sat, 19 Jan 2008 23:32:20 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH] increase login orb reply timeout
In-Reply-To: <4792823F.4070504@redhat.com>
MIME-Version: 1.0
References: <47916B89.2060900@redhat.com>
	<tkrat.53606c8d2165e248@s5r6.in-berlin.de>
	<4792823F.4070504@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Jan 19, 2008 6:05 PM, Jarod Wilson <jwilson@redhat.com> wrote:
> Stefan Richter wrote:
> > *All* my SBP-2 devices provide Unit_Characteristics.
>
> Hrm. Kristian, are we sure csr-dump[*] is reading the mgt_ORB_timeout
> correctly?... :)
>
> [*] http://cgit.freedesktop.org/~krh/juju/tree/test/csr-dump.c

Gah, ok, that's embarrassing... so maybe the unit characteristic entry
is pretty common and in any case, as Stefans logging patch shows, it's
easy enough to extract the max timeout.  So maybe we should just store
that value and use MAX(max_timeout, 20s) as the login timeout.

cheers,
Kristian



